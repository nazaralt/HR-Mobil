import 'package:flutter/material.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';

class HrEmployeesScreen extends StatefulWidget {
  const HrEmployeesScreen({super.key});

  @override
  State<HrEmployeesScreen> createState() => _HrEmployeesScreenState();
}

class _HrEmployeesScreenState extends State<HrEmployeesScreen> {
  void _refresh() => setState(() {});

  Future<void> _addEmployee() async {
    final adCtrl = TextEditingController();
    final soyadCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final telefonCtrl = TextEditingController();
    final pozisyonCtrl = TextEditingController();
    int? selectedDepId;

    final saved = await showDialog<bool>(
      context: context,
      builder: (_) {
        return StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: const Text('Personel Ekle'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: adCtrl,
                    decoration: const InputDecoration(labelText: 'Ad *'),
                  ),
                  TextField(
                    controller: soyadCtrl,
                    decoration: const InputDecoration(labelText: 'Soyad *'),
                  ),
                  TextField(
                    controller: emailCtrl,
                    decoration: const InputDecoration(labelText: 'E-posta'),
                  ),
                  TextField(
                    controller: telefonCtrl,
                    decoration: const InputDecoration(labelText: 'Telefon'),
                  ),
                  TextField(
                    controller: pozisyonCtrl,
                    decoration: const InputDecoration(labelText: 'Pozisyon *'),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<int>(
                    value: selectedDepId,
                    decoration: const InputDecoration(labelText: 'Departman *'),
                    items: MockDb.departmanlar.map((dep) {
                      return DropdownMenuItem<int>(
                        value: dep['id'] as int,
                        child: Text(dep['ad'].toString()),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setDialogState(() {
                        selectedDepId = value;
                      });
                    },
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
                child: const Text('Ekle'),
              ),
            ],
          ),
        );
      },
    );

    if (saved == true) {
      final ad = adCtrl.text.trim();
      final soyad = soyadCtrl.text.trim();
      final pozisyon = pozisyonCtrl.text.trim();

      if (ad.isEmpty || soyad.isEmpty || pozisyon.isEmpty || selectedDepId == null) {
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lütfen zorunlu alanları doldurun.')),
        );
        return;
      }

      MockDb.addEmployee(
        ad: ad,
        soyad: soyad,
        email: emailCtrl.text.trim(),
        telefon: telefonCtrl.text.trim(),
        pozisyon: pozisyon,
        departmanId: selectedDepId!,
      );
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Personel eklendi')));
      _refresh();
    }
  }

  Future<void> _editEmployee(Map<String, dynamic> emp) async {
    final adCtrl = TextEditingController(text: emp['ad']?.toString() ?? '');
    final soyadCtrl = TextEditingController(text: emp['soyad']?.toString() ?? '');
    final emailCtrl = TextEditingController(text: emp['email']?.toString() ?? '');
    final telefonCtrl = TextEditingController(text: emp['telefon']?.toString() ?? '');
    final pozisyonCtrl = TextEditingController(text: emp['pozisyon']?.toString() ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Personel Düzenle'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: adCtrl,
                decoration: const InputDecoration(labelText: 'Ad'),
              ),
              TextField(
                controller: soyadCtrl,
                decoration: const InputDecoration(labelText: 'Soyad'),
              ),
              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: 'E-posta'),
              ),
              TextField(
                controller: telefonCtrl,
                decoration: const InputDecoration(labelText: 'Telefon'),
              ),
              TextField(
                controller: pozisyonCtrl,
                decoration: const InputDecoration(labelText: 'Pozisyon'),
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
      MockDb.updateEmployee(
        id: emp['id'] as int,
        ad: adCtrl.text.trim(),
        soyad: soyadCtrl.text.trim(),
        email: emailCtrl.text.trim(),
        telefon: telefonCtrl.text.trim(),
        pozisyon: pozisyonCtrl.text.trim(),
      );
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Personel güncellendi')));
      _refresh();
    }
  }

  void _deleteEmployee(Map<String, dynamic> emp) {
    final ok = showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Personel Sil'),
        content: Text('${emp['ad']} ${emp['soyad']} adlı personeli silmek istediğinize emin misiniz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Sil'),
          ),
        ],
      ),
    );

    ok.then((confirmed) {
      if (confirmed == true) {
        final deleted = MockDb.deleteEmployee(emp['id'] as int);
        if (deleted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Personel silindi')));
          _refresh();
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Bu personelin izin talepleri var, silinemez.')),
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final emps = MockDb.calisanlar;

    return GradientScaffold(
      title: 'Personeller',
      actions: [
        IconButton(
          onPressed: () => _addEmployee(),
          icon: const Icon(Icons.add),
          tooltip: 'Personel Ekle',
        ),
      ],
      child: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: emps.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, i) {
          final e = emps[i];
          final dep = MockDb.departmentName(e['departmanId'] as int);

          return GlassCard(
            child: Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Color(0x22FFFFFF),
                  child: Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${e['ad']} ${e['soyad']}',
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 18),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$dep • ${e['pozisyon']}',
                        style: const TextStyle(
                            color: AppColors.textMuted, fontSize: 15),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => _editEmployee(e),
                  icon: const Icon(Icons.edit, color: Colors.white),
                  tooltip: 'Düzenle',
                ),
                IconButton(
                  onPressed: () => _deleteEmployee(e),
                  icon: const Icon(Icons.delete, color: Colors.redAccent),
                  tooltip: 'Sil',
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
