import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../core/routes/app_routes.dart';

class EmployeeHomeScreen extends StatelessWidget {
  const EmployeeHomeScreen({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Çıkış'),
        content: const Text('Çıkış yapmak istediğinize emin misiniz?'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Hayır')),
          ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Evet')),
        ],
      ),
    );

    if (ok == true) {
      AppSession.clear();
      if (context.mounted) {
        Navigator.pushNamedAndRemoveUntil(
            context, AppRoutes.login, (_) => false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      title: null,
      showBack: false,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 12),
          const Text(
            'Hoş Geldiniz',
            style: TextStyle(
                color: Colors.white, fontSize: 38, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'Personel Paneli',
            style: TextStyle(color: AppColors.textMuted, fontSize: 18),
          ),
          const SizedBox(height: 22),
          GradientPillButton(
            text: 'İzinlerim',
            icon: Icons.event_available_outlined,
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.empMyLeaves),
          ),
          const SizedBox(height: 12),
          GradientPillButton(
            text: 'İzin Talebi Oluştur',
            icon: Icons.edit_calendar_outlined,
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.empLeaveRequest),
          ),
          const SizedBox(height: 12),
          GradientPillButton(
            text: 'Bilgilerim (Düzenle)',
            icon: Icons.badge_outlined,
            onPressed: () => Navigator.pushNamed(context, AppRoutes.empProfile),
          ),
          const SizedBox(height: 12),
          GradientPillButton(
            text: 'Maaş Özeti',
            icon: Icons.account_balance_wallet,
            onPressed: () => Navigator.pushNamed(context, AppRoutes.empSalary),
          ),
          const SizedBox(height: 12),
          GradientPillButton(
            text: 'Çıkış Yap',
            icon: Icons.logout,
            onPressed: () => _confirmLogout(context),
          ),
        ],
      ),
    );
  }
}
