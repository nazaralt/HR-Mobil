import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';
import '../services/salary_service.dart';

class EmpSalaryScreen extends StatefulWidget {
  const EmpSalaryScreen({super.key});

  @override
  State<EmpSalaryScreen> createState() => _EmpSalaryScreenState();
}

class _EmpSalaryScreenState extends State<EmpSalaryScreen> {
  String _selectedMonth = '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    final cid = AppSession.calisanId ?? 0;
    final emp = MockDb.employeeById(cid);
    final maasBilgi = MockDb.getMaasBilgisi(cid);
    final sonBordro = MockDb.getSonBordro(cid);
    final detaylar = MockDb.getMaasDetaylari(cid, _selectedMonth);

    if (emp == null || maasBilgi == null) {
      return GradientScaffold(
        title: 'Maaş Özeti',
        child: const Center(
          child: Text(
            'Maaş bilgisi bulunamadı.',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    final baseSalary = (maasBilgi['baseSalary'] as num).toDouble();
    final vergiDilimi = (maasBilgi['vergiDilimi'] as num).toDouble();
    
    final mesaiSaatleri = (detaylar?['mesaiSaatleri'] as num?)?.toDouble() ?? 0.0;
    final mesaiKatsayisi = (detaylar?['mesaiKatsayisi'] as num?)?.toDouble() ?? 1.5;
    final yanHaklar = (detaylar?['yanHaklar'] as num?)?.toDouble() ?? 0.0;
    final prim = (detaylar?['prim'] as num?)?.toDouble() ?? 0.0;
    final besKesintisi = (detaylar?['besKesintisi'] as num?)?.toDouble() ?? 0.0;
    final avansMahsup = (detaylar?['avansMahsup'] as num?)?.toDouble() ?? 0.0;
    final eksikGunCezasi = (detaylar?['eksikGunCezasi'] as num?)?.toDouble() ?? 0.0;

    final ucretsizIzinKesintisi = SalaryService.calculateUnpaidLeaveDeduction(
      calisanId: cid,
      ayYil: _selectedMonth,
      baseSalary: baseSalary,
    );

    final mesaiUcreti = SalaryService.calculateOvertimePay(
      mesaiSaatleri: mesaiSaatleri,
      mesaiKatsayisi: mesaiKatsayisi,
      baseSalary: baseSalary,
    );

    final hesaplama = SalaryService.calculateNetSalary(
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

    return GradientScaffold(
      title: 'Maaş Özeti',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ay Seçimi
            _buildMonthSelector(),
            const SizedBox(height: 20),

            // Genel Bilgiler
            _buildGeneralInfo(maasBilgi, sonBordro, hesaplama),
            const SizedBox(height: 16),

            // Gelirler
            _buildIncomeSection(baseSalary, mesaiUcreti, yanHaklar, prim),
            const SizedBox(height: 16),

            // Kesintiler
            _buildDeductionsSection(hesaplama, besKesintisi, avansMahsup, 
                                   eksikGunCezasi, ucretsizIzinKesintisi),
            const SizedBox(height: 16),

            // Net Maaş
            _buildNetSalary(hesaplama['netMaas']!),
          ],
        ),
      ),
    );
  }

  Widget _buildMonthSelector() {
    return GlassCard(
      child: Row(
        children: [
          const Text(
            'Ay Seçimi:',
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.white.withOpacity(0.3)),
              ),
              child: DropdownButton<String>(
                value: _selectedMonth,
                isExpanded: true,
                dropdownColor: const Color(0xFF1A1A2E),
                style: const TextStyle(color: Colors.white),
                underline: const SizedBox(),
                items: _generateMonthOptions(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedMonth = value;
                    });
                  }
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<DropdownMenuItem<String>> _generateMonthOptions() {
    final now = DateTime.now();
    final items = <DropdownMenuItem<String>>[];
    
    for (int i = 0; i < 12; i++) {
      final date = DateTime(now.year, now.month - i, 1);
      final monthStr = '${date.year}-${date.month.toString().padLeft(2, '0')}';
      final monthName = _getMonthName(date.month);
      items.add(
        DropdownMenuItem(
          value: monthStr,
          child: Text('$monthName ${date.year}'),
        ),
      );
    }
    
    return items;
  }

  String _getMonthName(int month) {
    const months = [
      'Ocak', 'Şubat', 'Mart', 'Nisan', 'Mayıs', 'Haziran',
      'Temmuz', 'Ağustos', 'Eylül', 'Ekim', 'Kasım', 'Aralık'
    ];
    return months[month - 1];
  }

  Widget _buildGeneralInfo(
    Map<String, dynamic> maasBilgi,
    Map<String, dynamic>? sonBordro,
    Map<String, double> hesaplama,
  ) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Genel Bilgiler',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          _InfoRow('Brüt Maaş', '${(maasBilgi['baseSalary'] as num).toStringAsFixed(2)} ₺'),
          _InfoRow('Net Maaş (Hesaplanan)', 
              '${hesaplama['netMaas']?.toStringAsFixed(2) ?? '0.00'} ₺'),
          if (sonBordro != null) ...[
            _InfoRow('Son Ödeme Tarihi', sonBordro['odemeTarihi']?.toString() ?? '-'),
            _InfoRow('Son Ödeme Tutarı', 
                '${(sonBordro['netMaas'] as num?)?.toStringAsFixed(2) ?? '0.00'} ₺'),
          ],
        ],
      ),
    );
  }

  Widget _buildIncomeSection(
    double baseSalary,
    double mesaiUcreti,
    double yanHaklar,
    double prim,
  ) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Gelirler',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          _InfoRow('Brüt Maaş', '${baseSalary.toStringAsFixed(2)} ₺'),
          if (mesaiUcreti > 0)
            _InfoRow('Mesai Ücreti', '${mesaiUcreti.toStringAsFixed(2)} ₺'),
          if (yanHaklar > 0)
            _InfoRow('Yan Haklar', '${yanHaklar.toStringAsFixed(2)} ₺'),
          if (prim > 0)
            _InfoRow('Prim/Bonus', '${prim.toStringAsFixed(2)} ₺'),
          const Divider(color: Colors.white24, height: 24),
          _InfoRow('Toplam Gelir', 
              '${(baseSalary + mesaiUcreti + yanHaklar + prim).toStringAsFixed(2)} ₺',
              isBold: true),
        ],
      ),
    );
  }

  Widget _buildDeductionsSection(
    Map<String, double> hesaplama,
    double besKesintisi,
    double avansMahsup,
    double eksikGunCezasi,
    double ucretsizIzinKesintisi,
  ) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Kesintiler',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          _InfoRow('Gelir Vergisi', 
              '${hesaplama['gelirVergisi']!.toStringAsFixed(2)} ₺'),
          _InfoRow('SGK Kesintisi', 
              '${hesaplama['sgkKesintisi']!.toStringAsFixed(2)} ₺'),
          if (besKesintisi > 0)
            _InfoRow('BES Kesintisi', '${besKesintisi.toStringAsFixed(2)} ₺'),
          if (avansMahsup > 0)
            _InfoRow('Avans Mahsup', '${avansMahsup.toStringAsFixed(2)} ₺'),
          if (eksikGunCezasi > 0)
            _InfoRow('Eksik Gün Cezası', '${eksikGunCezasi.toStringAsFixed(2)} ₺'),
          if (ucretsizIzinKesintisi > 0)
            _InfoRow('Ücretsiz İzin Kesintisi', 
                '${ucretsizIzinKesintisi.toStringAsFixed(2)} ₺'),
          const Divider(color: Colors.white24, height: 24),
          _InfoRow('Toplam Kesintiler', 
              '${hesaplama['toplamKesintiler']!.toStringAsFixed(2)} ₺',
              isBold: true),
        ],
      ),
    );
  }

  Widget _buildNetSalary(double netMaas) {
    return GlassCard(
      child: Column(
        children: [
          const Text(
            'NET MAAŞ',
            style: TextStyle(
              color: Colors.white70,
              fontWeight: FontWeight.w700,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${netMaas.toStringAsFixed(2)} ₺',
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.w900,
              fontSize: 32,
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;

  const _InfoRow(this.label, this.value, {this.isBold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 14,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.normal,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              value,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: isBold ? FontWeight.w700 : FontWeight.normal,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}



