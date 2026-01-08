import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';
import '../core/routes/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cid = AppSession.calisanId ?? 0;
    final emp = MockDb.employeeById(cid);

    return GradientScaffold(
      title: 'Bilgilerim',
      actions: [
        IconButton(
          onPressed: () =>
              Navigator.pushNamed(context, AppRoutes.empEditProfile),
          icon: const Icon(Icons.edit),
          tooltip: 'Düzenle',
        )
      ],
      child: emp == null
          ? const Center(
              child: Text('Personel bilgisi bulunamadı.',
                  style: TextStyle(color: Colors.white)),
            )
          : LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 32,
                    ),
                    child: GlassCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${emp['ad']} ${emp['soyad']}',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 20),
                          ),
                          const SizedBox(height: 10),
                          _Row('Departman',
                              MockDb.departmentName(emp['departmanId'] as int)),
                          _Row('Pozisyon', (emp['pozisyon'] ?? '-').toString()),
                          _Row('E-posta', (emp['email'] ?? '-').toString()),
                          _Row('Telefon', (emp['telefon'] ?? '-').toString()),
                          const SizedBox(height: 10),
                          _Row('Toplam İzin', '${emp['izinToplam']} gün'),
                          _Row('Kullanılan', '${emp['izinKullanilan']} gün'),
                          _Row('Kalan',
                              '${(emp['izinToplam'] as int) - (emp['izinKullanilan'] as int)} gün'),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class _Row extends StatelessWidget {
  final String k;
  final String v;
  const _Row(this.k, this.v);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          SizedBox(
              width: 120,
              child: Text(k,
                  style: const TextStyle(color: Colors.white70, fontSize: 16))),
          Expanded(
              child: Text(v,
                  style: const TextStyle(color: Colors.white, fontSize: 16))),
        ],
      ),
    );
  }
}
