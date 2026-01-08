import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../core/routes/app_routes.dart';
import '../mock/mock_db.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _openPendingLeaves(BuildContext context) async {
    await Navigator.pushNamed(context, AppRoutes.hrPendingLeaves);
    if (mounted) setState(() {});
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Çıkış'),
        content: const Text('Çıkış yapmak istediğinize emin misiniz?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Hayır')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Evet')),
        ],
      ),
    );

    if (ok == true) {
      AppSession.clear();
      if (context.mounted) {
        Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (_) => false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingCount = MockDb.pendingRequests().length;

    return GradientScaffold(
      title: null,
      showBack: false,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SizedBox(height: 12),
          const Text(
            'Hoş Geldiniz',
            style: TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'İnsan Kaynakları Paneli',
            style: TextStyle(color: AppColors.textMuted, fontSize: 16),
          ),
          const SizedBox(height: 22),

          GradientPillButton(
            text: 'Bekleyen İzinler',
            icon: Icons.pending_actions,
            badgeCount: pendingCount > 0 ? pendingCount : null,
            onPressed: () => _openPendingLeaves(context),
          ),
          const SizedBox(height: 12),
          GradientPillButton(
            text: 'Personeller',
            icon: Icons.people_outline,
            onPressed: () => Navigator.pushNamed(context, AppRoutes.hrEmployees),
          ),
          const SizedBox(height: 12),
          GradientPillButton(
            text: 'Departmanlar',
            icon: Icons.apartment_outlined,
            onPressed: () => Navigator.pushNamed(context, AppRoutes.hrDepartments),
          ),
          const SizedBox(height: 12),
          GradientPillButton(
            text: 'İzin Yönetimi',
            icon: Icons.rule_folder_outlined,
            onPressed: () => Navigator.pushNamed(context, AppRoutes.hrLeaveManagement),
          ),
          const SizedBox(height: 12),
          GradientPillButton(
            text: 'Maaş Paneli',
            icon: Icons.account_balance_wallet,
            onPressed: () => Navigator.pushNamed(context, AppRoutes.hrSalary),
          ),
          const SizedBox(height: 12),
          GradientPillButton(
            text: 'Kasa Özeti',
            icon: Icons.dashboard,
            onPressed: () => Navigator.pushNamed(context, AppRoutes.hrKasa),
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
