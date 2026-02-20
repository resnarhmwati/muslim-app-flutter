import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '/../providers/infak_provider.dart';
import '/../utils/rupiah_formatter.dart';
import '../widget/header.dart';

const primaryPurple = Color(0xFF7E57C2);
const softPurple = Color(0xFFF3E5F5);

class InfakPage extends StatefulWidget {
  const InfakPage({super.key});

  @override
  State<InfakPage> createState() => _InfakPageState();
}

class _InfakPageState extends State<InfakPage> {
  final jumlahCtrl = TextEditingController();
  final ketCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<InfakProvider>().load();
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<InfakProvider>();

    return Scaffold(
      backgroundColor: softPurple,
      body: Column(
        children: [
          const HeaderWidget(title: "Infak"),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [

                /// TOTAL
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: _box(),
                  child: Column(
                    children: [
                      const Text(
                        "Total Infak Bulan Ini",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: primaryPurple,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        formatRupiah(prov.total),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// INPUT
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: _box(),
                  child: Column(
                    children: [

                      TextField(
                        controller: jumlahCtrl,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          RupiahInputFormatter(),
                        ],
                        decoration: InputDecoration(
                          labelText: "Jumlah Infak",
                          hintText: "Contoh: 10.000",
                          prefixText: "Rp ",
                          filled: true,
                          fillColor: softPurple,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      TextField(
                        controller: ketCtrl,
                        decoration: InputDecoration(
                          labelText: "Keterangan",
                          hintText: "Contoh: Sedekah Jumat",
                          filled: true,
                          fillColor: softPurple,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryPurple,
                            padding:
                                const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text("Tambah Infak",
                          style: TextStyle(
                            color: Colors.white,
                          ),),
                          onPressed: () {
                            final raw =
                                jumlahCtrl.text.replaceAll('.', '');
                            final jumlah = int.tryParse(raw) ?? 0;

                            if (jumlah > 0) {
                              prov.add(jumlah, ketCtrl.text);
                              jumlahCtrl.clear();
                              ketCtrl.clear();
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  "Riwayat Infak",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: primaryPurple,
                  ),
                ),

                const SizedBox(height: 8),

                prov.list.isEmpty
                    ? const Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(
                          child: Text(
                            "Belum ada infak",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics:
                            const NeverScrollableScrollPhysics(),
                        itemCount: prov.list.length,
                        itemBuilder: (_, i) {
                          final e = prov.list[i];

                          return Container(
                            margin:
                                const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.all(14),
                            decoration: _box(),
                            child: Row(
                              children: [
                                const Icon(
                                    Icons.volunteer_activism,
                                    color: primaryPurple),
                                const SizedBox(width: 10),

                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        formatRupiah(e['jumlah']),
                                        style: const TextStyle(
                                            fontWeight:
                                                FontWeight.bold),
                                      ),
                                      Text(
                                        e['keterangan'] ?? "",
                                        style: const TextStyle(
                                            fontSize: 12,
                                            color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                ),

                                IconButton(
                                  icon: const Icon(Icons.edit,
                                      size: 20),
                                  onPressed: () => _showEdit(e),
                                ),

                                IconButton(
                                  icon: const Icon(Icons.delete,
                                      size: 20,
                                      color: Colors.red),
                                  onPressed: () =>
                                      _confirmDelete(e['id']),
                                ),

                                Text(
                                  e['tanggal'],
                                  style: const TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// EDIT DIALOG
  void _showEdit(Map<String, dynamic> data) {
    final prov = context.read<InfakProvider>();

    final jumlahCtrl =
        TextEditingController(text: data['jumlah'].toString());
    final ketCtrl =
        TextEditingController(text: data['keterangan']);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Edit Infak"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: jumlahCtrl,
              keyboardType: TextInputType.number,
              decoration:
                  const InputDecoration(labelText: "Jumlah"),
            ),
            TextField(
              controller: ketCtrl,
              decoration:
                  const InputDecoration(labelText: "Keterangan"),
            ),
          ],
        ),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text("Update"),
            onPressed: () {
              final jumlah =
                  int.tryParse(jumlahCtrl.text) ?? 0;

              if (jumlah > 0) {
                prov.update(data['id'], jumlah, ketCtrl.text);
                Navigator.pop(context);
              }
            },
          ),
        ],
      ),
    );
  }

  /// DELETE DIALOG
  void _confirmDelete(int id) {
    final prov = context.read<InfakProvider>();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Hapus Infak?"),
        content: const Text("Data tidak bisa dikembalikan."),
        actions: [
          TextButton(
            child: const Text("Batal"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red),
            child: const Text("Hapus"),
            onPressed: () {
              prov.delete(id);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  BoxDecoration _box() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 5),
        )
      ],
    );
  }
}