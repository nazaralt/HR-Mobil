import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';

class MyLeavesScreen extends StatelessWidget {
  const MyLeavesScreen({super.key});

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

  int _calcDays(String startIso, String endIso) {
    final s = DateTime.tryParse(startIso);
    final e = DateTime.tryParse(endIso);
    if (s == null || e == null) return 0;
    final diff = e.difference(s).inDays;
    return diff >= 0 ? diff + 1 : 0;
  }

  @override
  Widget build(BuildContext context) {
    final cid = AppSession.calisanId ?? 0;
    final list =
        (cid == 0) ? <Map<String, dynamic>>[] : MockDb.requestsForEmployee(cid);

    return GradientScaffold(
      title: 'İzinlerim',
      child: list.isEmpty
          ? const Center(
              child: Text('Henüz izin talebin yok.',
                  style: TextStyle(color: Colors.white)),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final r = list[i];
                final tur = MockDb.leaveTypeName(r['izinTurId'] as int);
                final status = (r['durum'] ?? 'PENDING').toString();
                final start = r['baslangic'].toString();
                final end = r['bitis'].toString();
                final days = _calcDays(start, end);

                return GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '$tur ($days gün)',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          Icon(Icons.circle,
                              size: 12, color: _statusColor(status)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '$start  →  $end',
                        style: const TextStyle(
                            color: AppColors.textMuted, fontSize: 16),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Durum: $status',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 16),
                      ),
                      if ((r['aciklama'] ?? '')
                          .toString()
                          .trim()
                          .isNotEmpty) ...[
                        const SizedBox(height: 8),
                        Text(
                          'Açıklama: ${r['aciklama']}',
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 15),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
    );
  }
}
