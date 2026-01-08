import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';
import '../services/salary_service.dart';

class HrKasaScreen extends StatefulWidget {
  const HrKasaScreen({super.key});

  @override
  State<HrKasaScreen> createState() => _HrKasaScreenState();
}

class _HrKasaScreenState extends State<HrKasaScreen> {
  String _selectedMonth = '${DateTime.now().year}-${DateTime.now().month.toString().padLeft(2, '0')}';

  @override
  Widget build(BuildContext context) {
    // Güvenlik kontrolü
    if (!AppSession.isHr) {
      return GradientScaffold(
        title: 'Kasa Özeti',
        child: const Center(
          child: Text(
            'Bu sayfaya erişim yetkiniz yok.',
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    final kasaOzeti = SalaryService.calculateKasaOzeti(_selectedMonth);
    final butce = MockDb.getButce(_selectedMonth);
    final odemeTakvimi = MockDb.getOdemeTakvimi(_selectedMonth);
    final butceAsimi = butce != null && kasaOzeti['toplamPersonelMaliyeti'] > butce;

    return GradientScaffold(
      title: 'Kasa Özeti',
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ay Seçimi
            _buildMonthSelector(),
            const SizedBox(height: 20),

            // Bütçe Uyarısı
            if (butceAsimi) _buildBudgetWarning(butce!, kasaOzeti['toplamPersonelMaliyeti']),
            if (butceAsimi) const SizedBox(height: 16),

            // KPI Kartları
            _buildKPICards(kasaOzeti),
            const SizedBox(height: 20),

            // Ödeme Takvimi
            _buildPaymentSchedule(odemeTakvimi),
            const SizedBox(height: 20),

            // Departman Bazlı Dağılım
            _buildDepartmentDistribution(kasaOzeti['departmanHarcamalari']),
            const SizedBox(height: 20),

            // Detaylı Tablo
            _buildDetailTable(kasaOzeti),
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

  Widget _buildBudgetWarning(double butce, double toplamMaliyet) {
    final fark = toplamMaliyet - butce;
    return GlassCard(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          const Icon(Icons.warning, color: Colors.red, size: 32),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'BÜTÇE AŞIMI!',
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Bütçe: ${butce.toStringAsFixed(2)} ₺\n'
                  'Toplam Maliyet: ${toplamMaliyet.toStringAsFixed(2)} ₺\n'
                  'Fark: ${fark.toStringAsFixed(2)} ₺',
                  style: const TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKPICards(Map<String, dynamic> kasaOzeti) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _KPICard(
                title: 'Toplam Personel Maliyeti',
                value: kasaOzeti['toplamPersonelMaliyeti'],
                icon: Icons.attach_money,
                color: Colors.blue,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _KPICard(
                title: 'Toplam Net Maaş',
                value: kasaOzeti['toplamNetMaas'],
                icon: Icons.account_balance_wallet,
                color: Colors.green,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _KPICard(
                title: 'Toplam Vergi ve SGK',
                value: kasaOzeti['toplamVergiVeSGK'],
                icon: Icons.receipt_long,
                color: Colors.orange,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _KPICard(
                title: 'Ek Ödeme/Kesinti Dengesi',
                value: kasaOzeti['ekOdemeKesintiDengesi'],
                icon: Icons.balance,
                color: kasaOzeti['ekOdemeKesintiDengesi'] >= 0 
                    ? Colors.green 
                    : Colors.red,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPaymentSchedule(Map<String, int> takvim) {
    final now = DateTime.now();
    final parts = _selectedMonth.split('-');
    final year = int.tryParse(parts[0]) ?? now.year;
    final month = int.tryParse(parts[1]) ?? now.month;
    
    final maasGunu = DateTime(year, month, takvim['maasGunu']!);
    final sgkGunu = DateTime(year, month, takvim['sgkOdemeGunu']!);
    final vergiGunu = DateTime(year, month, takvim['vergiOdemeGunu']!);
    
    final today = DateTime.now();
    
    int _daysUntil(DateTime date) {
      if (date.isBefore(today)) return 0;
      return date.difference(today).inDays;
    }

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Ödeme Takvimi',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          _PaymentRow(
            label: 'Maaş Günü',
            date: maasGunu,
            daysLeft: _daysUntil(maasGunu),
          ),
          _PaymentRow(
            label: 'SGK Ödeme Günü',
            date: sgkGunu,
            daysLeft: _daysUntil(sgkGunu),
          ),
          _PaymentRow(
            label: 'Vergi/Stopaj Günü',
            date: vergiGunu,
            daysLeft: _daysUntil(vergiGunu),
          ),
        ],
      ),
    );
  }

  Widget _buildDepartmentDistribution(Map<int, double>? departmanHarcamalari) {
    if (departmanHarcamalari == null || departmanHarcamalari.isEmpty) {
      return const SizedBox();
    }

    final toplam = departmanHarcamalari.values.fold(0.0, (a, b) => a + b);
    if (toplam == 0) return const SizedBox();

    final items = departmanHarcamalari.entries.map((e) {
      final dep = MockDb.departmentName(e.key);
      final yuzde = (e.value / toplam * 100);
      return {'dep': dep, 'tutar': e.value, 'yuzde': yuzde};
    }).toList()
      ..sort((a, b) => (b['yuzde'] as double).compareTo(a['yuzde'] as double));

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Departman Bazlı Dağılım',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 12),
          ...items.map((item) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  SizedBox(
                    width: 120,
                    child: Text(
                      item['dep'].toString(),
                      style: const TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ),
                  Expanded(
                    child: LinearProgressIndicator(
                      value: (item['yuzde'] as double) / 100,
                      backgroundColor: Colors.white.withOpacity(0.1),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Colors.blue.withOpacity(0.7),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 80,
                    child: Text(
                      '${(item['yuzde'] as double).toStringAsFixed(1)}%',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      textAlign: TextAlign.right,
                    ),
                  ),
                  SizedBox(
                    width: 100,
                    child: Text(
                      '${(item['tutar'] as double).toStringAsFixed(0)} ₺',
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                      textAlign: TextAlign.right,
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildDetailTable(Map<String, dynamic> kasaOzeti) {
    final netMaasDurum = _getPaymentStatus('netMaas');
    final sgkDurum = _getPaymentStatus('sgk');
    final vergiDurum = _getPaymentStatus('vergi');
    final yanHaklarDurum = _getPaymentStatus('yanHaklar');

    final toplamSGK = (kasaOzeti['toplamSGKIsveren'] as double) + 
                     (kasaOzeti['toplamSGKIsci'] as double);
    final toplamVergi = (kasaOzeti['toplamGelirVergisi'] as double) + 
                       (kasaOzeti['toplamDamgaVergisi'] as double);
    final genelToplam = kasaOzeti['toplamNetMaas'] + toplamSGK + toplamVergi + 
                       (kasaOzeti['toplamYanHaklar'] as double);

    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Detaylı Tablo',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 16),
          _TableRow(
            kalem: 'Net Maaşlar',
            tutar: kasaOzeti['toplamNetMaas'],
            durum: netMaasDurum,
          ),
          _TableRow(
            kalem: 'SGK İşveren + İşçi',
            tutar: toplamSGK,
            durum: sgkDurum,
          ),
          _TableRow(
            kalem: 'Gelir / Damga Vergisi',
            tutar: toplamVergi,
            durum: vergiDurum,
          ),
          _TableRow(
            kalem: 'Yan Haklar (Yol/Yemek)',
            tutar: kasaOzeti['toplamYanHaklar'],
            durum: yanHaklarDurum,
          ),
          const Divider(color: Colors.white24, height: 32),
          _TableRow(
            kalem: 'GENEL TOPLAM',
            tutar: genelToplam,
            durum: null,
            isTotal: true,
          ),
        ],
      ),
    );
  }

  String _getPaymentStatus(String type) {
    // Basit bir durum belirleme mantığı
    final parts = _selectedMonth.split('-');
    final year = int.tryParse(parts[0]) ?? DateTime.now().year;
    final month = int.tryParse(parts[1]) ?? DateTime.now().month;
    final now = DateTime.now();
    
    if (year < now.year || (year == now.year && month < now.month)) {
      return '✅ Ödendi';
    } else if (year == now.year && month == now.month) {
      return '⚠️ Beklemede';
    } else {
      return '🗓️ Planlandı';
    }
  }
}

class _KPICard extends StatelessWidget {
  final String title;
  final double value;
  final IconData icon;
  final Color color;

  const _KPICard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '${value.toStringAsFixed(0)} ₺',
            style: TextStyle(
              color: color,
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _PaymentRow extends StatelessWidget {
  final String label;
  final DateTime date;
  final int daysLeft;

  const _PaymentRow({
    required this.label,
    required this.date,
    required this.daysLeft,
  });

  @override
  Widget build(BuildContext context) {
    final dateStr = '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.'
        '${date.year}';

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
          Text(
            dateStr,
            style: const TextStyle(color: Colors.white, fontSize: 14),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: daysLeft <= 3 
                  ? Colors.red.withOpacity(0.2)
                  : daysLeft <= 10
                      ? Colors.orange.withOpacity(0.2)
                      : Colors.green.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              daysLeft > 0 ? '$daysLeft Gün Kaldı' : 'Geçti',
              style: TextStyle(
                color: daysLeft <= 3 
                    ? Colors.red
                    : daysLeft <= 10
                        ? Colors.orange
                        : Colors.green,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TableRow extends StatelessWidget {
  final String kalem;
  final double tutar;
  final String? durum;
  final bool isTotal;

  const _TableRow({
    required this.kalem,
    required this.tutar,
    this.durum,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              kalem,
              style: TextStyle(
                color: isTotal ? Colors.white : Colors.white70,
                fontSize: isTotal ? 16 : 14,
                fontWeight: isTotal ? FontWeight.w900 : FontWeight.normal,
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              '${tutar.toStringAsFixed(0)} ₺',
              style: TextStyle(
                color: isTotal ? Colors.green : Colors.white,
                fontSize: isTotal ? 18 : 14,
                fontWeight: isTotal ? FontWeight.w900 : FontWeight.normal,
              ),
              textAlign: TextAlign.right,
            ),
          ),
          if (durum != null)
            Expanded(
              flex: 1,
              child: Text(
                durum!,
                style: TextStyle(
                  color: durum!.contains('✅')
                      ? Colors.green
                      : durum!.contains('⚠️')
                          ? Colors.orange
                          : durum!.contains('❌')
                              ? Colors.red
                              : Colors.blue,
                  fontSize: 12,
                ),
                textAlign: TextAlign.right,
              ),
            ),
        ],
      ),
    );
  }
}

