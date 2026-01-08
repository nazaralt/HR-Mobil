import 'package:flutter/material.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';

class HrLeaveRequestsScreen extends StatefulWidget {
  const HrLeaveRequestsScreen({super.key});

  @override
  State<HrLeaveRequestsScreen> createState() => _HrLeaveRequestsScreenState();
}

class _HrLeaveRequestsScreenState extends State<HrLeaveRequestsScreen> {
  void _refresh() => setState(() {});

  void _approve(Map<String, dynamic> r) {
    MockDb.setRequestStatus(r['id'] as int, 'ONAYLANDI');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('İzin talebi onaylandı')),
    );
    _refresh(); // pending listten düşer
  }

  void _reject(Map<String, dynamic> r) {
    MockDb.setRequestStatus(r['id'] as int, 'REDDEDİLDİ');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('İzin talebi reddedildi')),
    );
    _refresh();
  }

  int _calcDays(String startIso, String endIso) {
    final s = DateTime.tryParse(startIso);
    final e = DateTime.tryParse(endIso);
    if (s == null || e == null) return 0;
    final diff = e.difference(s).inDays;
    return diff >= 0 ? diff + 1 : 0;
  }

  @override
  Widget build(BuildContext context) {
    final list = MockDb.pendingRequests();

    return GradientScaffold(
      title: 'Bekleyen İzin Talepleri',
      child: list.isEmpty
          ? const Center(
              child: Text('Bekleyen talep yok.',
                  style: TextStyle(color: Colors.white)),
            )
          : ListView.separated(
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
                final days = _calcDays(
                    r['baslangic'].toString(), r['bitis'].toString());

                return GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(adSoyad,
                          style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900)),
                      const SizedBox(height: 6),
                      Text('$dep • $tur',
                          style: const TextStyle(color: AppColors.textMuted)),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text('${r['baslangic']} - ${r['bitis']}',
                              style: const TextStyle(color: Colors.white70)),
                          const SizedBox(width: 12),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '$days gün',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if ((r['aciklama'] ?? '')
                          .toString()
                          .trim()
                          .isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text('Açıklama: ${r['aciklama']}',
                            style: const TextStyle(color: Colors.white70)),
                      ],
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                foregroundColor: Colors.white,
                                shape: const StadiumBorder(),
                              ),
                              onPressed: () => _approve(r),
                              child: const Text('Onayla',
                                  style: TextStyle(fontSize: 16)),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                foregroundColor: Colors.white,
                                shape: const StadiumBorder(),
                              ),
                              onPressed: () => _reject(r),
                              child: const Text('Reddet',
                                  style: TextStyle(fontSize: 16)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
