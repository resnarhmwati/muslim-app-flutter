import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/../providers/ceramah_provider.dart';
import '../widget/header.dart';
import 'ceramah_detail.dart';

const primaryPurple = Color(0xFF7E57C2);
const softPurple = Color(0xFFF3E5F5);

class CeramahPage extends StatefulWidget {
  const CeramahPage({super.key});

  @override
  State<CeramahPage> createState() => _CeramahPageState();
}

class _CeramahPageState extends State<CeramahPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<CeramahProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<CeramahProvider>();

    return Scaffold(
      backgroundColor: softPurple,
      resizeToAvoidBottomInset: true,
      body: Column(
        children: [

          const HeaderWidget(title: "Ceramah"),

          Expanded(
            child: prov.list.isEmpty
                ? _emptyState()
                : ListView.builder(
                    padding: const EdgeInsets.all(14),
                    itemCount: prov.list.length,
                    itemBuilder: (_, i) {
                      final d = prov.list[i];
                      return _ceramahCard(d, prov);
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: primaryPurple,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Tambah Ceramah",
            style: TextStyle(color: Colors.white)),
        onPressed: () => _openForm(),
      ),
    );
  }

  Widget _emptyState() {
    return const Center(
      child: Text(
        "Belum ada ceramah",
        style: TextStyle(color: Colors.grey),
      ),
    );
  }

  Widget _ceramahCard(Map<String, dynamic> d, CeramahProvider prov) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () async {
        final result = await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CeramahDetailPage(data: d),
          ),
        );

        if (result == "edit") {
          _openForm(data: d);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 3),
            )
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.menu_book, color: primaryPurple),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d['judul'],
                    style: const TextStyle(
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    "${d['penceramah']} • ${d['tanggal']}",
                    style: const TextStyle(
                        fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ===============================
  /// FIXED SMOOTH BOTTOM SHEET
  /// ===============================
  void _openForm({Map<String, dynamic>? data}) {
    final prov = context.read<CeramahProvider>();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _CeramahForm(
        provider: prov,
        data: data,
      ),
    );
  }
}

/// ===============================
/// FORM WIDGET DIPISAH (ANTI LAG)
/// ===============================
class _CeramahForm extends StatefulWidget {
  final CeramahProvider provider;
  final Map<String, dynamic>? data;

  const _CeramahForm({
    required this.provider,
    this.data,
  });

  @override
  State<_CeramahForm> createState() => _CeramahFormState();
}

class _CeramahFormState extends State<_CeramahForm> {
  late TextEditingController judul;
  late TextEditingController ustadz;
  late TextEditingController isi;

  @override
  void initState() {
    super.initState();
    judul = TextEditingController(text: widget.data?['judul'] ?? "");
    ustadz =
        TextEditingController(text: widget.data?['penceramah'] ?? "");
    isi = TextEditingController(text: widget.data?['isi'] ?? "");
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedPadding(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius:
              BorderRadius.vertical(top: Radius.circular(24)),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Text(
                widget.data == null
                    ? "Tambah Ceramah"
                    : "Edit Ceramah",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: primaryPurple,
                ),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: judul,
                autofocus: true,
                decoration: _input("Judul"),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: ustadz,
                decoration: _input("Penceramah"),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: isi,
                maxLines: 4,
                decoration: _input("Isi Ceramah"),
              ),

              const SizedBox(height: 20),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryPurple,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    widget.data == null
                        ? "Tambah"
                        : "Update",
                    style:
                        const TextStyle(color: Colors.white),
                  ),
                  onPressed: () {
                    if (widget.data == null) {
                      widget.provider.tambah(
                          judul.text,
                          ustadz.text,
                          isi.text);
                    } else {
                      widget.provider.edit(
                          widget.data!['id'],
                          judul.text,
                          ustadz.text,
                          isi.text);
                    }

                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  InputDecoration _input(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: softPurple,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
    );
  }
}