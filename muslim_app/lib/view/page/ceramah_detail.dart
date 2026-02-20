import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/../providers/ceramah_provider.dart';
import '../widget/header.dart';

const primaryPurple = Color(0xFF7E57C2);
const accentPurple = Color(0xFFB39DDB);
const softPurple = Color(0xFFF3E5F5);

class CeramahDetailPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const CeramahDetailPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final prov = context.read<CeramahProvider>();

    return Scaffold(
      backgroundColor: softPurple,

      body: Column(
        children: [

          /// ===== HEADER WIDGET KAMU =====
          HeaderWidget(
            title: "Detail Ceramah",
            action: Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.white),
                  onPressed: () {
                    Navigator.pop(context, "edit");
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.white),
                  onPressed: () async {
                    final ok = await showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        title: const Text("Hapus Ceramah?"),
                        content: const Text(
                            "Data yang dihapus tidak bisa dikembalikan."),
                        actions: [
                          TextButton(
                            onPressed: () =>
                                Navigator.pop(context, false),
                            child: const Text("Batal"),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryPurple,
                            ),
                            onPressed: () =>
                                Navigator.pop(context, true),
                            child: const Text("Hapus"),
                          ),
                        ],
                      ),
                    );

                    if (ok == true) {
                      await prov.hapus(data['id']);
                      Navigator.pop(context);
                    }
                  },
                ),
              ],
            ),
          ),

          /// ===== CONTENT =====
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    )
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    /// JUDUL
                    Text(
                      data['judul'] ?? "",
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: primaryPurple,
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// META INFO
                    _metaRow(Icons.person, data['penceramah']),
                    const SizedBox(height: 8),
                    _metaRow(Icons.calendar_today, data['tanggal']),

                    const SizedBox(height: 20),
                    const Divider(),

                    const SizedBox(height: 12),

                    /// ISI CERAMAH
                    Text(
                      data['isi'] ?? "",
                      style: const TextStyle(
                        fontSize: 15,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// ACTION BUTTONS (PREMIUM STYLE)
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.edit),
                            label: const Text("Edit"),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: primaryPurple,
                              side: const BorderSide(
                                  color: primaryPurple),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () {
                              Navigator.pop(context, "edit");
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton.icon(
                            icon: const Icon(Icons.delete, color: Colors.white),
                            label: const Text("Hapus",
                            style: TextStyle(
                              color: Colors.white,
                            )),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: primaryPurple,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () async {
                              final ok = await showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(16),
                                  ),
                                  title:
                                      const Text("Hapus Ceramah?"),
                                  content: const Text(
                                      "Data tidak bisa dikembalikan."),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(
                                              context, false),
                                      child:
                                          const Text("Batal"),
                                    ),
                                    ElevatedButton(
                                      style:
                                          ElevatedButton.styleFrom(
                                        backgroundColor:
                                            primaryPurple,
                                      ),
                                      onPressed: () =>
                                          Navigator.pop(
                                              context, true),
                                      child:
                                          const Text("Hapus"),
                                    ),
                                  ],
                                ),
                              );

                              if (ok == true) {
                                await prov.hapus(data['id']);
                                Navigator.pop(context);
                              }
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _metaRow(IconData icon, String? text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: primaryPurple),
        const SizedBox(width: 8),
        Text(
          text ?? "",
          style: const TextStyle(
            fontSize: 14,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }
}