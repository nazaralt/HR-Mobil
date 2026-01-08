import 'package:flutter/material.dart';
import 'package:ik_izin_takip/core/routes/session/app_session.dart';



import '../theme/ui_components.dart';

class LeaveRequestScreen extends StatefulWidget {
  const LeaveRequestScreen({super.key});

  @override
  State<LeaveRequestScreen> createState() => _LeaveRequestScreenState();
}

class _LeaveRequestScreenState extends State<LeaveRequestScreen> {
  final _leaveService = LeaveService();
  final _api = ApiClient();

  final _descCtrl = TextEditingController();

  bool _loading = true;

  List<Map<String, dynamic>> _izinTur = [];
  int? _selectedIzinTurId;

  int? _departmanId;

  DateTime? _start;
  DateTime? _end;

  @override
  void initState() {
    super.initState();
    _initData();
  }

  @override
  void dispose() {
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _initData() async {
    setState(() => _loading = true);
    try {
      // 1) IzinTur listesi
      final tur = await _api.getList('/IzinTur');
      _izinTur = tur.map((e) => e as Map<String, dynamic>).toList();

      // 2) Personelin departmanId’sini Calisanlar’dan bul
      final cid = AppSession.calisanId;
      if (cid == null) {
        throw Exception(
            "calisanId bulunamadı. (EMP user kaydında calisanId olmalı)");
      }

      final calisanlar = await _api.getList('/Calisanlar');
      final emp = calisanlar
          .map((e) => e as Map<String, dynamic>)
          .firstWhere((x) => (x['id'].toString()) == cid.toString());

      final depVal = emp['departmanId'];
      _departmanId = depVal is int ? depVal : int.tryParse(depVal.toString());

      setState(() {});
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Veri hazırlama hatası: $e")),
      );
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  String _fmt(DateTime? d) {
    if (d == null) return "Seçilmedi";
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final day = d.day.toString().padLeft(2, '0');
    return "$y-$m-$day";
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

  Future<void> _submit() async {
    final cid = AppSession.calisanId;
    if (cid == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Oturum bilgisi yok (calisanId).")),
      );
      return;
    }
    if (_departmanId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Departman bilgisi bulunamadı.")),
      );
      return;
    }
    if (_selectedIzinTurId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("İzin türü seçin.")),
      );
      return;
    }
    if (_start == null || _end == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Başlangıç ve bitiş tarihi seçin.")),
      );
      return;
    }
    if (_end!.isBefore(_start!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Bitiş tarihi başlangıçtan önce olamaz.")),
      );
      return;
    }

    try {
      await _leaveService.createRequest(
        calisanId: cid,
        departmanId: _departmanId!,
        izinTurId: _selectedIzinTurId!,
        baslangicTarih: _fmt(_start),
        bitisTarih: _fmt(_end),
        aciklama: _descCtrl.text.trim(),
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Talep oluşturuldu (PENDING).")),
      );

      setState(() {
        _selectedIzinTurId = null;
        _start = null;
        _end = null;
        _descCtrl.clear();
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Talep oluşturma hatası: $e")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      title: "İzin Talebi Oluştur",
      child: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "İzin Türü",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<int>(
                        initialValue: _selectedIzinTurId,
                        dropdownColor: const Color(0xFF252538),
                        iconEnabledColor: Colors.white,
                        items: _izinTur.map((t) {
                          final id = t['id'] is int
                              ? t['id'] as int
                              : int.parse(t['id'].toString());
                          return DropdownMenuItem(
                            value: id,
                            child: Text(
                              (t['ad'] ?? '').toString(),
                              style: const TextStyle(color: Colors.white),
                            ),
                          );
                        }).toList(),
                        onChanged: (v) =>
                            setState(() => _selectedIzinTurId = v),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: "Seçiniz",
                          hintStyle: TextStyle(color: Color(0xFFB9B9C7)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Başlangıç Tarihi",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Text(_fmt(_start),
                                style: const TextStyle(color: Colors.white70)),
                          ),
                          TextButton(
                            onPressed: _pickStart,
                            child: const Text("Seç"),
                          ),
                        ],
                      ),
                      const Divider(color: Color(0x22FFFFFF)),
                      const Text("Bitiş Tarihi",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          Expanded(
                            child: Text(_fmt(_end),
                                style: const TextStyle(color: Colors.white70)),
                          ),
                          TextButton(
                            onPressed: _pickEnd,
                            child: const Text("Seç"),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("Açıklama",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _descCtrl,
                        maxLines: 4,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: "Açıklama yazın...",
                          hintStyle: TextStyle(color: Color(0xFFB9B9C7)),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                GradientPillButton(
                  text: "Talep Oluştur",
                  icon: Icons.send_outlined,
                  onPressed: _submit,
                ),
              ],
            ),
    );
  }
}

class LeaveService {
  Future<void> createRequest({required int calisanId, required int departmanId, required int izinTurId, required String baslangicTarih, required String bitisTarih, required String aciklama}) async {}
}

class ApiClient {
  Future getList(String s) async {}
}
