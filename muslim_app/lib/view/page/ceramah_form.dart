import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/../providers/ceramah_provider.dart';

const primaryPurple = Color(0xFF7E57C2);
const softPurple = Color(0xFFF3E5F5);

class CeramahFormPage extends StatefulWidget {
  final Map<String, dynamic>? data;
  const CeramahFormPage({super.key, this.data});

  @override
  State<CeramahFormPage> createState() => _CeramahFormPageState();
}

class _CeramahFormPageState extends State<CeramahFormPage> {
  late TextEditingController judul;
  late TextEditingController ustadz;
  late TextEditingController isi;

  @override
  void initState() {
    super.initState();
    judul = TextEditingController(text: widget.data?['judul'] ?? "");
    ustadz = TextEditingController(text: widget.data?['penceramah'] ?? "");
    isi = TextEditingController(text: widget.data?['isi'] ?? "");
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.read<CeramahProvider>();

    return Scaffold(
      backgroundColor: softPurple,
      appBar: AppBar(
        backgroundColor: primaryPurple,
        title: Text(widget.data == null ? "Tambah Ceramah" : "Edit Ceramah"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: judul, decoration: _input("Judul")),
            const SizedBox(height: 16),
            TextField(controller: ustadz, decoration: _input("Penceramah")),
            const SizedBox(height: 16),
            TextField(
              controller: isi,
              maxLines: 6,
              decoration: _input("Isi Ceramah"),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: primaryPurple),
                child: const Text("Simpan"),
                onPressed: () {
                  if (widget.data == null) {
                    prov.tambah(judul.text, ustadz.text, isi.text);
                  } else {
                    prov.edit(widget.data!['id'], judul.text, ustadz.text, isi.text);
                  }
                  Navigator.pop(context);
                },
              ),
            )
          ],
        ),
      ),
    );
  }

  InputDecoration _input(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}