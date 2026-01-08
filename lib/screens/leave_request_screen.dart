import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';
import '../theme/ui_components.dart';
import '../mock/mock_db.dart';

class LeaveRequestScreen extends StatefulWidget {
  const LeaveRequestScreen({super.key});

  @override
  State<LeaveRequestScreen> createState() => _LeaveRequestScreenState();
}

class _LeaveRequestScreenState extends State<LeaveRequestScreen> {
  int? _izinTurId;
  DateTime? _start;
  DateTime? _end;
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  String _fmt(DateTime? d) {
    if (d == null) return 'Seçilmedi';
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return '$y-$m-$day';
  }

  Future<void> _pickStart() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
      initialDate: _start ?? now,
    );
    if (picked != null) setState(() => _start = picked);
  }

  Future<void> _pickEnd() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 2),
      initialDate: _end ?? (_start ?? now),
    );
    if (picked != null) setState(() => _end = picked);
  }

  void _submit() {
    final cid = AppSession.calisanId ?? 0;
    if (cid == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Oturum yok. Lütfen tekrar giriş yapın.')),
      );
      return;
    }
    if (_izinTurId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('İzin türü seçin.')),
      );
      return;
    }
    if (_start == null || _end == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Başlangıç ve bitiş tarihi seçin.')),
      );
      return;
    }
    if (_end!.isBefore(_start!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bitiş tarihi başlangıçtan önce olamaz.')),
      );
      return;
    }

    MockDb.createRequest(
      calisanId: cid,
      izinTurId: _izinTurId!,
      baslangic: _fmt(_start),
      bitis: _fmt(_end),
      aciklama: _descCtrl.text.trim(),
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Talep oluşturuldu (PENDING).')),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      title: 'İzin Talebi Oluştur',
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          GlassCard(
            child: DropdownButtonFormField<int>(
              initialValue: _izinTurId,
              dropdownColor: const Color(0xFF252538),
              iconEnabledColor: Colors.white,
              items: MockDb.izinTur.map((t) {
                return DropdownMenuItem(
                  value: t['id'] as int,
                  child: Text(t['ad'].toString(),
                      style: const TextStyle(color: Colors.white)),
                );
              }).toList(),
              onChanged: (v) => setState(() => _izinTurId = v),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'İzin Türü Seçiniz',
                hintStyle: TextStyle(color: AppColors.textMuted),
              ),
            ),
          ),
          const SizedBox(height: 12),
          GlassCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Başlangıç Tarihi',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                        child: Text(_fmt(_start),
                            style: const TextStyle(color: Colors.white70))),
                    TextButton(onPressed: _pickStart, child: const Text('Seç')),
                  ],
                ),
                const Divider(color: Color(0x22FFFFFF)),
                const Text('Bitiş Tarihi',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                        child: Text(_fmt(_end),
                            style: const TextStyle(color: Colors.white70))),
                    TextButton(onPressed: _pickEnd, child: const Text('Seç')),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          GlassCard(
            child: TextField(
              controller: _descCtrl,
              maxLines: 4,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                border: InputBorder.none,
                hintText: 'Açıklama',
                hintStyle: TextStyle(color: AppColors.textMuted),
              ),
            ),
          ),
          const SizedBox(height: 16),
          GradientPillButton(
            text: 'Talep Oluştur',
            icon: Icons.send_outlined,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
