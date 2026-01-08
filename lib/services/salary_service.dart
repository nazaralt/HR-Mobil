import '../mock/mock_db.dart';

class SalaryService {
  // Günlük ücret hesaplama (aylık maaş / 30)
  static double calculateDailySalary(double monthlySalary) {
    return monthlySalary / 30.0;
  }

  // Ücretsiz izin kesintisi hesaplama
  static double calculateUnpaidLeaveDeduction({
    required int calisanId,
    required String ayYil, // "2024-12" formatında
    required double baseSalary,
  }) {
    // Ay ve yılı parse et
    final parts = ayYil.split('-');
    if (parts.length != 2) return 0.0;
    
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    if (year == null || month == null) return 0.0;

    // O ay içindeki ücretsiz izinleri bul
    final startDate = DateTime(year, month, 1);
    final endDate = DateTime(year, month + 1, 0); // Ayın son günü

    final unpaidLeaves = MockDb.izinTalep.where((r) {
      if (r['calisanId'] != calisanId) return false;
      if (r['durum'] != 'ONAYLANDI') return false;
      
      final izinTurId = r['izinTurId'] as int;
      final izinTurAd = MockDb.leaveTypeName(izinTurId);
      if (izinTurAd != 'Ücretsiz İzin') return false;

      final baslangic = DateTime.tryParse(r['baslangic'].toString());
      final bitis = DateTime.tryParse(r['bitis'].toString());
      
      if (baslangic == null || bitis == null) return false;

      // İzin bu ay içinde mi?
      return (baslangic.isAfter(startDate.subtract(const Duration(days: 1))) &&
              baslangic.isBefore(endDate.add(const Duration(days: 1)))) ||
             (bitis.isAfter(startDate.subtract(const Duration(days: 1))) &&
              bitis.isBefore(endDate.add(const Duration(days: 1))));
    }).toList();

    if (unpaidLeaves.isEmpty) return 0.0;

    // Toplam ücretsiz izin günü
    double totalDays = 0.0;
    for (final leave in unpaidLeaves) {
      final baslangic = DateTime.tryParse(leave['baslangic'].toString());
      final bitis = DateTime.tryParse(leave['bitis'].toString());
      if (baslangic == null || bitis == null) continue;

      // Ay içindeki günleri hesapla
      final leaveStart = baslangic.isBefore(startDate) ? startDate : baslangic;
      final leaveEnd = bitis.isAfter(endDate) ? endDate : bitis;
      
      final days = leaveEnd.difference(leaveStart).inDays + 1;
      totalDays += days;
    }

    final dailySalary = calculateDailySalary(baseSalary);
    return totalDays * dailySalary;
  }

  // Mesai ücreti hesaplama
  static double calculateOvertimePay({
    required double mesaiSaatleri,
    required double mesaiKatsayisi,
    required double baseSalary,
  }) {
    final saatlikUcret = baseSalary / 160.0; // Aylık 160 saat varsayımı
    return mesaiSaatleri * saatlikUcret * mesaiKatsayisi;
  }

  // Net maaş hesaplama
  static Map<String, double> calculateNetSalary({
    required double brutMaas,
    required double vergiDilimi,
    required double mesaiUcreti,
    required double yanHaklar,
    required double prim,
    required double besKesintisi,
    required double avansMahsup,
    required double eksikGunCezasi,
    required double ucretsizIzinKesintisi,
  }) {
    // Toplam gelir
    final toplamGelir = brutMaas + mesaiUcreti + yanHaklar + prim;

    // Toplam kesintiler
    final gelirVergisi = toplamGelir * vergiDilimi;
    final sgkKesintisi = brutMaas * 0.15; // %15 SGK kesintisi
    final toplamKesintiler = gelirVergisi + sgkKesintisi + besKesintisi + 
                             avansMahsup + eksikGunCezasi + ucretsizIzinKesintisi;

    // Net maaş
    final netMaas = toplamGelir - toplamKesintiler;

    return {
      'brutMaas': brutMaas,
      'toplamGelir': toplamGelir,
      'gelirVergisi': gelirVergisi,
      'sgkKesintisi': sgkKesintisi,
      'toplamKesintiler': toplamKesintiler,
      'netMaas': netMaas > 0 ? netMaas : 0.0,
    };
  }

  // Yıl içi kümülatif vergi matrahı
  static double calculateCumulativeTaxBase(int calisanId, int year) {
    double total = 0.0;
    
    for (final entry in MockDb.bordroKayitlari.entries) {
      final ayYil = entry.key;
      if (!ayYil.startsWith(year.toString())) continue;
      
      final bordro = entry.value[calisanId];
      if (bordro != null) {
        total += (bordro['brutMaas'] as num).toDouble();
      }
    }
    
    return total;
  }

  // Kasa özeti hesaplama - Tüm personeller için
  static Map<String, dynamic> calculateKasaOzeti(String ayYil) {
    double toplamBrutMaas = 0.0;
    double toplamNetMaas = 0.0;
    double toplamSGKIsveren = 0.0;
    double toplamSGKIsci = 0.0;
    double toplamGelirVergisi = 0.0;
    double toplamDamgaVergisi = 0.0;
    double toplamYanHaklar = 0.0;
    double toplamPrim = 0.0;
    double toplamKesintiler = 0.0;

    final departmanHarcamalari = <int, double>{};

    // Tüm personeller için hesapla
    for (final emp in MockDb.calisanlar) {
      final calisanId = emp['id'] as int;
      final maasBilgi = MockDb.getMaasBilgisi(calisanId);
      if (maasBilgi == null) continue;

      final baseSalary = (maasBilgi['baseSalary'] as num).toDouble();
      final vergiDilimi = (maasBilgi['vergiDilimi'] as num).toDouble();
      final detaylar = MockDb.getMaasDetaylari(calisanId, ayYil) ?? {};

      final mesaiSaatleri = (detaylar['mesaiSaatleri'] as num?)?.toDouble() ?? 0.0;
      final mesaiKatsayisi = (detaylar['mesaiKatsayisi'] as num?)?.toDouble() ?? 1.5;
      final yanHaklar = (detaylar['yanHaklar'] as num?)?.toDouble() ?? 0.0;
      final prim = (detaylar['prim'] as num?)?.toDouble() ?? 0.0;
      final besKesintisi = (detaylar['besKesintisi'] as num?)?.toDouble() ?? 0.0;
      final avansMahsup = (detaylar['avansMahsup'] as num?)?.toDouble() ?? 0.0;
      final eksikGunCezasi = (detaylar['eksikGunCezasi'] as num?)?.toDouble() ?? 0.0;

      final ucretsizIzinKesintisi = calculateUnpaidLeaveDeduction(
        calisanId: calisanId,
        ayYil: ayYil,
        baseSalary: baseSalary,
      );

      final mesaiUcreti = calculateOvertimePay(
        mesaiSaatleri: mesaiSaatleri,
        mesaiKatsayisi: mesaiKatsayisi,
        baseSalary: baseSalary,
      );

      final hesaplama = calculateNetSalary(
        brutMaas: baseSalary,
        vergiDilimi: vergiDilimi,
        mesaiUcreti: mesaiUcreti,
        yanHaklar: yanHaklar,
        prim: prim,
        besKesintisi: besKesintisi,
        avansMahsup: avansMahsup,
        eksikGunCezasi: eksikGunCezasi,
        ucretsizIzinKesintisi: ucretsizIzinKesintisi,
      );

      // Toplamlar
      toplamBrutMaas += baseSalary;
      toplamNetMaas += hesaplama['netMaas']!;
      toplamSGKIsveren += baseSalary * 0.205; // %20.5 SGK işveren payı
      toplamSGKIsci += hesaplama['sgkKesintisi']!;
      toplamGelirVergisi += hesaplama['gelirVergisi']!;
      toplamDamgaVergisi += baseSalary * 0.00759; // %0.759 damga vergisi
      toplamYanHaklar += yanHaklar;
      toplamPrim += prim;
      toplamKesintiler += hesaplama['toplamKesintiler']!;

      // Departman bazlı harcama
      final depId = emp['departmanId'] as int;
      final toplamMaliyet = baseSalary + (baseSalary * 0.205) + hesaplama['gelirVergisi']! + 
                           toplamDamgaVergisi + yanHaklar + prim;
      departmanHarcamalari[depId] = (departmanHarcamalari[depId] ?? 0.0) + toplamMaliyet;
    }

    final toplamPersonelMaliyeti = toplamBrutMaas + toplamSGKIsveren + toplamGelirVergisi + 
                                   toplamDamgaVergisi + toplamYanHaklar + toplamPrim;
    final toplamVergiVeSGK = toplamSGKIsveren + toplamSGKIsci + toplamGelirVergisi + 
                             toplamDamgaVergisi;
    final ekOdemeKesintiDengesi = (toplamPrim + toplamYanHaklar) - toplamKesintiler;

    return {
      'toplamPersonelMaliyeti': toplamPersonelMaliyeti,
      'toplamNetMaas': toplamNetMaas,
      'toplamVergiVeSGK': toplamVergiVeSGK,
      'ekOdemeKesintiDengesi': ekOdemeKesintiDengesi,
      'toplamBrutMaas': toplamBrutMaas,
      'toplamSGKIsveren': toplamSGKIsveren,
      'toplamSGKIsci': toplamSGKIsci,
      'toplamGelirVergisi': toplamGelirVergisi,
      'toplamDamgaVergisi': toplamDamgaVergisi,
      'toplamYanHaklar': toplamYanHaklar,
      'departmanHarcamalari': departmanHarcamalari,
    };
  }
}

