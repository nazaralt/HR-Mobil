import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';
import '../services/salary_service.dart';

class HrSalaryScreen extends StatefulWidget {
  const HrSalaryScreen({super.key});

  @override
  State<HrSalaryScreen> createState() => _HrSalaryScreenState();
}

class _HrSalaryScreenState extends State<HrSalaryScreen> {
  int? _selectedEmployeeId;
  String _selectedMonth = '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}';
  final Map<String, TextEditingController> _controllers = {};

  @override
  void initState() {
    super.initState();
    _initializeControllers();
  }

  void _initializeControllers() {
    _controllers['mesaiSaatleri'] = TextEditingController(text: '0');
    _controllers['mesaiKatsayisi'] = TextEditingController(text: '1.5');
    _controllers['yanHaklar'] = TextEditingController(text: '0');
    _controllers['prim'] = TextEditingController(text: '0');
    _controllers['besKesintisi'] = TextEditingController(text: '0');
    _controllers['avansMahsup'] = TextEditingController(text: '0');
    _controllers['eksikGunCezasi'] = TextEditingController(text: '0');
  }

  @override
  void dispose() {
    for (final ctrl in _controllers.values) {
      ctrl.dispose();
    }
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _loadExistingData() {
    if (_selectedEmployeeId == null) return;
    
    final detaylar = MockDb.getMaasDetaylari(_selectedEmployeeId!, _selectedMonth);
    if (detaylar != null) {
      _controllers['mesaiSaatleri']!.text = (detaylar['mesaiSaatleri'] ?? 0).toString();
      _controllers['mesaiKatsayisi']!.text = (detaylar['mesaiKatsayisi'] ?? 1.5).toString();
      _controllers['yanHaklar']!.text = (detaylar['yanHaklar'] ?? 0).toString();
      _controllers['prim']!.text = (detaylar['prim'] ?? 0).toString();
      _controllers['besKesintisi']!.text = (detaylar['besKesintisi'] ?? 0).toString();
      _controllers['avansMahsup']!.text = (detaylar['avansMahsup'] ?? 0).toString();
      _controllers['eksikGunCezasi']!.text = (detaylar['eksikGunCezasi'] ?? 0).toString();
    } else {
      _initializeControllers();
    }
    _refresh();
  }

  Map<String, double> _calculateSalary() {
    if (_selectedEmployeeId == null) return {};

    final maasBilgi = MockDb.getMaasBilgisi(_selectedEmployeeId!);
    if (maasBilgi == null) return {};

    final baseSalary = (maasBilgi['baseSalary'] as num).toDouble();
    final vergiDilimi = (maasBilgi['vergiDilimi'] as num).toDouble();

    final mesaiSaatleri = double.tryParse(_controllers['mesaiSaatleri']!.text) ?? 0.0;
    final mesaiKatsayisi = double.tryParse(_controllers['mesaiKatsayisi']!.text) ?? 1.5;
    final yanHaklar = double.tryParse(_controllers['yanHaklar']!.text) ?? 0.0;
    final prim = double.tryParse(_controllers['prim']!.text) ?? 0.0;
    final besKesintisi = double.tryParse(_controllers['besKesintisi']!.text) ?? 0.0;
    final avansMahsup = double.tryParse(_controllers['avansMahsup']!.text) ?? 0.0;
    final eksikGunCezasi = double.tryParse(_controllers['eksikGunCezasi']!.text) ?? 0.0;

    final ucretsizIzinKesintisi = SalaryService.calculateUnpaidLeaveDeduction(
      calisanId: _selectedEmployeeId!,
      ayYil: _selectedMonth,
      baseSalary: baseSalary,
    );

    final mesaiUcreti = SalaryService.calculateOvertimePay(
      mesaiSaatleri: mesaiSaatleri,
      mesaiKatsayisi: mesaiKatsayisi,
      baseSalary: baseSalary,
    );

    return SalaryService.calculateNetSalary(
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
  }

  void _saveBordro() {
    if (_selectedEmployeeId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen personel seçin.')),
      );
      return;
    }

    final hesaplama = _calculateSalary();
    if (hesaplama.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maaş bilgisi bulunamadı.')),
      );
      return;
    }

    final maasBilgi = MockDb.getMaasBilgisi(_selectedEmployeeId!);
    final baseSalary = (maasBilgi!['baseSalary'] as num).toDouble();

    final bordro = {
      'odemeTarihi': DateTime.now().toIso8601String().split('T')[0],
      'brutMaas': hesaplama['brutMaas'],
      'netMaas': hesaplama['netMaas'],
      'durum': 'ONAYLANDI',
    };

    final detaylar = {
      'mesaiSaatleri': double.tryParse(_controllers['mesaiSaatleri']!.text) ?? 0.0,
      'mesaiKatsayisi': double.tryParse(_controllers['mesaiKatsayisi']!.text) ?? 1.5,
      'yanHaklar': double.tryParse(_controllers['yanHaklar']!.text) ?? 0.0,
      'prim': double.tryParse(_controllers['prim']!.text) ?? 0.0,
      'besKesintisi': double.tryParse(_controllers['besKesintisi']!.text) ?? 0.0,
      'avansMahsup': double.tryParse(_controllers['avansMahsup']!.text) ?? 0.0,
      'eksikGunCezasi': double.tryParse(_controllers['eksikGunCezasi']!.text) ?? 0.0,
    };

    MockDb.saveBordro(
      calisanId: _selectedEmployeeId!,
      ayYil: _selectedMonth,
      bordro: bordro,
      detaylar: detaylar,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Bordro kaydedildi.')),
    );
    _refresh();
  }

  void _copyToClipboard(String text) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Kopyalandı')),
    );
  }

  Future<void> _addSalaryInfo(Map<String, dynamic> emp) async {
    final baseSalaryCtrl = TextEditingController();
    final ibanCtrl = TextEditingController();
    final bankaAdiCtrl = TextEditingController();

    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Maaş Bilgisi Ekle'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: baseSalaryCtrl,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(labelText: 'Brüt Maaş (₺) *'),
              ),
              TextField(
                controller: ibanCtrl,
                decoration: const InputDecoration(labelText: 'IBAN *'),
              ),
              TextField(
                controller: bankaAdiCtrl,
                decoration: const InputDecoration(labelText: 'Banka Adı *'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Kaydet'),
          ),
        ],
      ),
    );

    if (saved == true) {
      final baseSalary = double.tryParse(baseSalaryCtrl.text.trim());
      final iban = ibanCtrl.text.trim();
      final bankaAdi = bankaAdiCtrl.text.trim();

      if (baseSalary == null || iban.isEmpty || bankaAdi.isEmpty) {
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lütfen tüm alanları doldurun.')),
        );
        return;
      }

      MockDb.updateMaasBilgisi(
        calisanId: emp['id'] as int,
        baseSalary: baseSalary,
        iban: iban,
        bankaAdi: bankaAdi,
      );

      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Maaş bilgisi eklendi')),
      );
      _refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    // Güvenlik kontrolü
    if (!AppSession.isHr) {
      return GradientScaffold(
        title: 'Maaş Paneli',
        child: const Center(
          child: Text(
            'Bu sayfaya erişim yetkiniz yok.',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    final selectedEmp = _selectedEmployeeId != null
        ? MockDb.employeeById(_selectedEmployeeId!)
        : null;
    final maasBilgi = _selectedEmployeeId != null
        ? MockDb.getMaasBilgisi(_selectedEmployeeId!)
        : null;
    final sonBordro = _selectedEmployeeId != null
        ? MockDb.getSonBordro(_selectedEmployeeId!)
        : null;
    final hesaplama = _calculateSalary();

    return GradientScaffold(
      title: 'Maaş Paneli',
      child: _selectedEmployeeId == null
          ? _buildEmployeeSelection()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Personel seçimi ve ay seçimi
                  _buildHeader(selectedEmp!),
                  const SizedBox(height: 16),

                  // Genel Bilgiler Tablosu
                  _buildGeneralInfo(maasBilgi, sonBordro, hesaplama),
                  const SizedBox(height: 16),

                  // İzin ve Maaş İlişkisi
                  _buildLeaveIntegration(),
                  const SizedBox(height: 16),

                  // Ek Ödemeler ve Kesintiler
                  _buildAdditionalPayments(),
                  const SizedBox(height: 16),

                  // Bordro Önizleme
                  _buildSalaryPreview(hesaplama),
                  const SizedBox(height: 16),

                  // Kaydet Butonu
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saveBordro,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        'Bordroyu Kaydet',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildEmployeeSelection() {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: MockDb.calisanlar.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final emp = MockDb.calisanlar[i];
        final dep = MockDb.departmentName(emp['departmanId'] as int);
        final hasSalary = MockDb.getMaasBilgisi(emp['id'] as int) != null;

        return GlassCard(
          child: ListTile(
            leading: const CircleAvatar(
              backgroundColor: Color(0x22FFFFFF),
              child: Icon(Icons.person, color: Colors.white),
            ),
            title: Text(
              '${emp['ad']} ${emp['soyad']}',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 18,
              ),
            ),
            subtitle: Text(
              '$dep • ${emp['pozisyon']}',
              style: const TextStyle(color: AppColors.textMuted, fontSize: 15),
            ),
            trailing: hasSalary
                ? const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16)
                : IconButton(
                    icon: const Icon(Icons.add, color: Colors.green),
                    onPressed: () => _addSalaryInfo(emp),
                    tooltip: 'Maaş Bilgisi Ekle',
                  ),
            onTap: hasSalary
                ? () {
                    setState(() {
                      _selectedEmployeeId = emp['id'] as int;
                    });
                    _loadExistingData();
                  }
                : null,
          ),
        );
      },
    );
  }

  Widget _buildHeader(Map<String, dynamic> emp) {
    return GlassCard(
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${emp['ad']} ${emp['soyad']}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      MockDb.departmentName(emp['departmanId'] as int),
                      style: const TextStyle(color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _selectedEmployeeId = null;
                  });
                },
                icon: const Icon(Icons.close, color: Colors.white),
                tooltip: 'Geri',
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Text(
                'Ay Seçimi:',
                style: TextStyle(color: Colors.white70, fontSize: 14),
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
                        _loadExistingData();
                      }
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  List<DropdownMenuItem<String>> _generateMonthOptions() {
    final now = DateTime.now();
    final items = <DropdownMenuItem<String>>[];
    
    // Son 12 ay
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
    Map<String, dynamic>? maasBilgi,
    Map<String, dynamic>? sonBordro,
    Map<String, double> hesaplama,
  ) {
    if (maasBilgi == null) return const SizedBox();

    final baseSalary = (maasBilgi['baseSalary'] as num).toDouble();
    final iban = maasBilgi['iban']?.toString() ?? '-';
    final bankaAdi = maasBilgi['bankaAdi']?.toString() ?? '-';
    final year = int.tryParse(_selectedMonth.split('-')[0]) ?? DateTime.now().year;
    final kumulatifMatrah = SalaryService.calculateCumulativeTaxBase(
      _selectedEmployeeId!,
      year,
    );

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
          _InfoRow('Brüt Maaş', '${baseSalary.toStringAsFixed(2)} ₺'),
          _InfoRow('Net Maaş (Hesaplanan)', 
              '${hesaplama['netMaas']?.toStringAsFixed(2) ?? '0.00'} ₺'),
          if (sonBordro != null) ...[
            _InfoRow('Son Ödeme Tarihi', sonBordro['odemeTarihi']?.toString() ?? '-'),
            _InfoRow('Son Ödeme Tutarı', 
                '${(sonBordro['netMaas'] as num?)?.toStringAsFixed(2) ?? '0.00'} ₺'),
          ],
          _InfoRow('Kümülatif Vergi Matrahı', 
              '${kumulatifMatrah.toStringAsFixed(2)} ₺'),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: _InfoRow('Banka', bankaAdi),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: _InfoRow('IBAN', iban.length > 20 
                          ? '${iban.substring(0, 20)}...' 
                          : iban),
                    ),
                    IconButton(
                      onPressed: () => _copyToClipboard(iban),
                      icon: const Icon(Icons.copy, color: Colors.white, size: 18),
                      tooltip: 'Kopyala',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLeaveIntegration() {
    if (_selectedEmployeeId == null) return const SizedBox();

    final maasBilgi = MockDb.getMaasBilgisi(_selectedEmployeeId!);
    if (maasBilgi == null) return const SizedBox();

    final baseSalary = (maasBilgi['baseSalary'] as num).toDouble();
    final ucretsizIzinKesintisi = SalaryService.calculateUnpaidLeaveDeduction(
      calisanId: _selectedEmployeeId!,
      ayYil: _selectedMonth,
      baseSalary: baseSalary,
    );

    // Bu ay içindeki izinleri bul
    final parts = _selectedMonth.split('-');
    final year = int.tryParse(parts[0]);
    final month = int.tryParse(parts[1]);
    if (year == null || month == null) return const SizedBox();

    final startDate = DateTime(year, month, 1);
    final endDate = DateTime(year, month + 1, 0);

    final ayIcindekiIzinler = MockDb.izinTalep.where((r) {
      if (r['calisanId'] != _selectedEmployeeId) return false;
      final baslangic = DateTime.tryParse(r['baslangic'].toString());
      final bitis = DateTime.tryParse(r['bitis'].toString());
      if (baslangic == null || bitis == null) return false;
      return (baslangic.isAfter(startDate.subtract(const Duration(days: 1))) &&
              baslangic.isBefore(endDate.add(const Duration(days: 1))));
    }).toList();

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'İzin ve Maaş İlişkisi',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          _InfoRow('Ücretsiz İzin Kesintisi', 
              '${ucretsizIzinKesintisi.toStringAsFixed(2)} ₺'),
          if (ucretsizIzinKesintisi > 0)
            Text(
              'Bu ay ücretsiz izin kullanıldı',
              style: TextStyle(
                color: Colors.orange.shade300,
                fontSize: 12,
              ),
            ),
          const SizedBox(height: 8),
          if (ayIcindekiIzinler.isNotEmpty) ...[
            const Text(
              'Bu Ay İçindeki İzinler:',
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
            const SizedBox(height: 4),
            ...ayIcindekiIzinler.map((izin) {
              final tur = MockDb.leaveTypeName(izin['izinTurId'] as int);
              final durum = izin['durum'].toString();
              final baslangic = izin['baslangic'].toString();
              final bitis = izin['bitis'].toString();
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• $tur: $baslangic - $bitis ($durum)',
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
              );
            }),
          ] else
            const Text(
              'Bu ay için izin kaydı yok',
              style: TextStyle(color: Colors.white70, fontSize: 12),
            ),
        ],
      ),
    );
  }

  Widget _buildAdditionalPayments() {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ek Ödemeler ve Kesintiler',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildTextField('mesaiSaatleri', 'Mesai Saatleri'),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildTextField('mesaiKatsayisi', 'Mesai Katsayısı'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          _buildTextField('yanHaklar', 'Yan Haklar (₺)'),
          const SizedBox(height: 8),
          _buildTextField('prim', 'Prim/Bonus (₺)'),
          const SizedBox(height: 8),
          _buildTextField('besKesintisi', 'BES Kesintisi (₺)'),
          const SizedBox(height: 8),
          _buildTextField('avansMahsup', 'Avans Mahsup (₺)'),
          const SizedBox(height: 8),
          _buildTextField('eksikGunCezasi', 'Eksik Gün Cezası (₺)'),
        ],
      ),
    );
  }

  Widget _buildTextField(String key, String label) {
    return TextField(
      controller: _controllers[key],
      keyboardType: TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Colors.white),
        ),
      ),
      style: const TextStyle(color: Colors.white),
      onChanged: (_) => _refresh(),
    );
  }

  Widget _buildSalaryPreview(Map<String, double> hesaplama) {
    if (hesaplama.isEmpty) return const SizedBox();

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Bordro Önizleme',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          _InfoRow('Brüt Maaş', '${hesaplama['brutMaas']!.toStringAsFixed(2)} ₺'),
          _InfoRow('Mesai Ücreti', 
              '${SalaryService.calculateOvertimePay(
                mesaiSaatleri: double.tryParse(_controllers['mesaiSaatleri']!.text) ?? 0.0,
                mesaiKatsayisi: double.tryParse(_controllers['mesaiKatsayisi']!.text) ?? 1.5,
                baseSalary: (MockDb.getMaasBilgisi(_selectedEmployeeId!)!['baseSalary'] as num).toDouble(),
              ).toStringAsFixed(2)} ₺'),
          _InfoRow('Yan Haklar', 
              '${(double.tryParse(_controllers['yanHaklar']!.text) ?? 0.0).toStringAsFixed(2)} ₺'),
          _InfoRow('Prim', 
              '${(double.tryParse(_controllers['prim']!.text) ?? 0.0).toStringAsFixed(2)} ₺'),
          _InfoRow('Toplam Gelir', 
              '${hesaplama['toplamGelir']!.toStringAsFixed(2)} ₺'),
          const Divider(color: Colors.white24, height: 24),
          _InfoRow('Gelir Vergisi', 
              '${hesaplama['gelirVergisi']!.toStringAsFixed(2)} ₺'),
          _InfoRow('SGK Kesintisi', 
              '${hesaplama['sgkKesintisi']!.toStringAsFixed(2)} ₺'),
          _InfoRow('BES Kesintisi', 
              '${(double.tryParse(_controllers['besKesintisi']!.text) ?? 0.0).toStringAsFixed(2)} ₺'),
          _InfoRow('Ücretsiz İzin Kesintisi', 
              '${SalaryService.calculateUnpaidLeaveDeduction(
                calisanId: _selectedEmployeeId!,
                ayYil: _selectedMonth,
                baseSalary: (MockDb.getMaasBilgisi(_selectedEmployeeId!)!['baseSalary'] as num).toDouble(),
              ).toStringAsFixed(2)} ₺'),
          _InfoRow('Toplam Kesintiler', 
              '${hesaplama['toplamKesintiler']!.toStringAsFixed(2)} ₺'),
          const Divider(color: Colors.white24, height: 24),
          Text(
            'NET MAAŞ: ${hesaplama['netMaas']!.toStringAsFixed(2)} ₺',
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.w900,
              fontSize: 20,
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

  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 160,
            child: Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

