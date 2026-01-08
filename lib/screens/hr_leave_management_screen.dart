import 'package:flutter/material.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';

class HrLeaveManagementScreen extends StatefulWidget {
  const HrLeaveManagementScreen({super.key});

  @override
  State<HrLeaveManagementScreen> createState() =>
      _HrLeaveManagementScreenState();
}

class _HrLeaveManagementScreenState extends State<HrLeaveManagementScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _refresh() => setState(() {});

  Future<void> _openForm({Map<String, dynamic>? item}) async {
    final ctrl = TextEditingController(text: item?['ad']?.toString() ?? '');
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(item == null ? 'İzin Türü Ekle' : 'İzin Türü Düzenle'),
        content: TextField(
          controller: ctrl,
          decoration: const InputDecoration(labelText: 'Ad'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('İptal')),
          ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Kaydet')),
        ],
      ),
    );

    if (saved == true) {
      final ad = ctrl.text.trim();
      if (ad.isEmpty) return;
      if (item == null) {
        MockDb.addLeaveType(ad);
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('İzin türü eklendi')));
      } else {
        MockDb.updateLeaveType(id: item['id'] as int, ad: ad);
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('İzin türü güncellendi')));
      }
      _refresh();
    }
  }

  void _delete(Map<String, dynamic> item) {
    final ok = MockDb.deleteLeaveType(item['id'] as int);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Bu izin türü taleplerde kullanılıyor, silinemez.')),
      );
      return;
    }
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('İzin türü silindi')));
    _refresh();
  }

  Color _statusColor(String status) {
    switch (status.toUpperCase()) {
      case 'ONAYLANDI':
        return Colors.green;
      case 'REDDEDİLDİ':
        return Colors.red;
      default:
        return Colors.orange;
    }
  }

  String _statusText(String status) {
    switch (status.toUpperCase()) {
      case 'ONAYLANDI':
        return 'Onaylandı';
      case 'REDDEDİLDİ':
        return 'Reddedildi';
      default:
        return 'Beklemede';
    }
  }

  int _calcDays(String startIso, String endIso) {
    final s = DateTime.tryParse(startIso);
    final e = DateTime.tryParse(endIso);
    if (s == null || e == null) return 0;
    final diff = e.difference(s).inDays;
    return diff >= 0 ? diff + 1 : 0;
  }

  Widget _buildLeaveTypesTab() {
    final list = MockDb.izinTur;

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final t = list[i];

        return GlassCard(
          child: Row(
            children: [
              Expanded(
                child: Text(
                  t['ad'].toString(),
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 18),
                ),
              ),
              IconButton(
                onPressed: () => _openForm(item: t),
                icon: const Icon(Icons.edit, color: Colors.white),
              ),
              IconButton(
                onPressed: () => _delete(t),
                icon: const Icon(Icons.delete, color: Colors.redAccent),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHistoryTab() {
    final list = MockDb.processedRequests();

    if (list.isEmpty) {
      return const Center(
        child: Text(
          'Geçmişte onaylanan veya reddedilen izin talebi yok.',
          style: TextStyle(color: Colors.white),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: list.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, i) {
        final r = list[i];
        final emp = MockDb.employeeById(r['calisanId'] as int);
        final adSoyad =
            emp == null ? '-' : '${emp['ad']} ${emp['soyad']}';
        final dep = emp == null
            ? '-'
            : MockDb.departmentName(emp['departmanId'] as int);
        final tur = MockDb.leaveTypeName(r['izinTurId'] as int);
        final durum = (r['durum'] ?? 'PENDING').toString();
        final durumRenk = _statusColor(durum);
        final durumText = _statusText(durum);

        return GlassCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      adSoyad,
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.w900),
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: durumRenk.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: durumRenk, width: 1.5),
                    ),
                    child: Text(
                      durumText,
                      style: TextStyle(
                        color: durumRenk,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                '$dep • $tur',
                style: const TextStyle(color: AppColors.textMuted),
              ),
              const SizedBox(height: 6),
              Row(
                children: [
                  Text(
                    '${r['baslangic']} - ${r['bitis']}',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${_calcDays(r['baslangic'].toString(), r['bitis'].toString())} gün',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
              if ((r['aciklama'] ?? '').toString().trim().isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  'Açıklama: ${r['aciklama']}',
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      title: 'İzin Yönetimi',
      actions: [
        if (_tabController.index == 0)
          IconButton(
              onPressed: () => _openForm(),
              icon: const Icon(Icons.add),
              tooltip: 'Ekle'),
      ],
      child: Column(
        children: [
          TabBar(
            controller: _tabController,
            onTap: (_) => setState(() {}),
            labelColor: Colors.white,
            unselectedLabelColor: AppColors.textMuted,
            indicatorColor: Colors.white,
            tabs: const [
              Tab(text: 'İzin Türleri'),
              Tab(text: 'Geçmiş İzinler'),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildLeaveTypesTab(),
                _buildHistoryTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
