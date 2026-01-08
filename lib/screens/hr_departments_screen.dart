import 'package:flutter/material.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';

class HrDepartmentsScreen extends StatefulWidget {
  const HrDepartmentsScreen({super.key});

  @override
  State<HrDepartmentsScreen> createState() => _HrDepartmentsScreenState();
}

class _HrDepartmentsScreenState extends State<HrDepartmentsScreen> {
  void _refresh() => setState(() {});

  Future<void> _openForm({Map<String, dynamic>? dep}) async {
    final adCtrl = TextEditingController(text: dep?['ad']?.toString() ?? '');
    final acikCtrl =
        TextEditingController(text: dep?['aciklama']?.toString() ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(dep == null ? 'Departman Ekle' : 'Departman Düzenle'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
                controller: adCtrl,
                decoration: const InputDecoration(labelText: 'Ad')),
            TextField(
              controller: acikCtrl,
              decoration: const InputDecoration(labelText: 'Açıklama'),
            ),
          ],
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
      final ad = adCtrl.text.trim();
      final acik = acikCtrl.text.trim();
      if (ad.isEmpty) return;

      if (dep == null) {
        MockDb.addDepartment(ad: ad, aciklama: acik);
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Departman eklendi')),
        );
      } else {
        MockDb.updateDepartment(id: dep['id'] as int, ad: ad, aciklama: acik);
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Departman güncellendi')),
        );
      }
      _refresh();
    }
  }

  void _delete(Map<String, dynamic> dep) {
    final ok = MockDb.deleteDepartment(dep['id'] as int);
    if (!ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bu departmanda çalışan var, silinemez.')),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Departman silindi')),
    );
    _refresh();
  }

  @override
  Widget build(BuildContext context) {
    final list = MockDb.departmanlar;

    return GradientScaffold(
      title: 'Departmanlar',
      actions: [
        IconButton(
          onPressed: () => _openForm(),
          icon: const Icon(Icons.add),
          tooltip: 'Ekle',
        )
      ],
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: list.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final d = list[i];
          final count = MockDb.departmentEmployeeCount(d['id'] as int);

          return GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  d['ad'].toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 6),
                Text('Çalışan: $count',
                    style:
                        const TextStyle(color: Colors.white70, fontSize: 16)),
                if ((d['aciklama'] ?? '').toString().trim().isNotEmpty) ...[
                  const SizedBox(height: 6),
                  Text(d['aciklama'].toString(),
                      style: const TextStyle(
                          color: AppColors.textMuted, fontSize: 15)),
                ],
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            shape: const StadiumBorder()),
                        onPressed: () => _openForm(dep: d),
                        child: const Text('Düzenle'),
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
                        onPressed: () => _delete(d),
                        child: const Text('Sil'),
                      ),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
