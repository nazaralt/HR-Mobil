import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _emailCtrl = TextEditingController();
  final _telCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    final emp = MockDb.employeeById(AppSession.calisanId ?? 0);
    _emailCtrl.text = (emp?['email'] ?? '').toString();
    _telCtrl.text = (emp?['telefon'] ?? '').toString();
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _telCtrl.dispose();
    super.dispose();
  }

  void _save() {
    final cid = AppSession.calisanId ?? 0;
    if (cid == 0) return;

    MockDb.updateEmployeeContact(
      id: cid,
      email: _emailCtrl.text.trim(),
      telefon: _telCtrl.text.trim(),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Bilgiler güncellendi')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      title: 'Bilgileri Düzenle',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GlassCard(
            child: Column(
              children: [
                TextField(
                  controller: _emailCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    labelText: 'E-posta',
                    labelStyle: TextStyle(color: AppColors.textMuted),
                  ),
                ),
                const Divider(color: Color(0x22FFFFFF)),
                TextField(
                  controller: _telCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    labelText: 'Telefon',
                    labelStyle: TextStyle(color: AppColors.textMuted),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          GradientPillButton(
              text: 'Kaydet', icon: Icons.save_outlined, onPressed: _save),
        ],
      ),
    );
  }
}
