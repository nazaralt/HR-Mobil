import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';
import '../core/routes/app_routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _userCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _userCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    final u = _userCtrl.text.trim();
    final p = _passCtrl.text.trim();

    if (u.isEmpty || p.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kullanıcı adı ve şifre girin.')),
      );
      return;
    }

    setState(() => _loading = true);

    await Future.delayed(
        const Duration(milliseconds: 250)); // ufak animasyon hissi

    final user = MockDb.findUser(u, p);
    setState(() => _loading = false);

    if (user == null) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kullanıcı adı/şifre hatalı.')),
      );
      return;
    }

    AppSession.userId = user['id'] as int;
    AppSession.role = user['role'] as String;
    AppSession.calisanId = user['calisanId'] as int;

    if (!mounted) return;

    if (AppSession.isHr) {
      Navigator.pushReplacementNamed(context, AppRoutes.hrHome);
    } else {
      Navigator.pushReplacementNamed(context, AppRoutes.empHome);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      title: null,
      showBack: false,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: Column(
              children: [
                const SizedBox(height: 40),
                const Text(
                  "Hoş Geldiniz",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.w800,
                    color: Colors.white,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Devam etmek için giriş yapın",
                  style: TextStyle(color: AppColors.textMuted),
                ),
                const SizedBox(height: 46),
                DarkInput(
                  label: "Kullanıcı Adı",
                  hint: "kullaniciadi@ornek.com",
                  icon: Icons.person_outline,
                  controller: _userCtrl,
                ),
                const SizedBox(height: 22),
                DarkInput(
                  label: "Şifre",
                  hint: "••••••••",
                  icon: Icons.lock_outline,
                  controller: _passCtrl,
                  obscure: true,
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.textMuted,
                  ),
                  child: const Text("Şifremi Unuttum",
                      style: TextStyle(fontSize: 18)),
                ),
                const SizedBox(height: 18),
                _loading
                    ? const Padding(
                        padding: EdgeInsets.all(12),
                        child: CircularProgressIndicator(),
                      )
                    : GradientPillButton(
                        text: "Giriş Yap",
                        onPressed: _login,
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
