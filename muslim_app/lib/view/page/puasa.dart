import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/../providers/puasa_provider.dart';
import '../widget/header.dart';

const primaryPurple = Color(0xFF7E57C2);
const softPurple = Color(0xFFF3E5F5);

class PuasaPage extends StatefulWidget {
  const PuasaPage({super.key});

  @override
  State<PuasaPage> createState() => _PuasaPageState();
}

class _PuasaPageState extends State<PuasaPage> {
  final alasanCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<PuasaProvider>().loadToday();
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<PuasaProvider>();

    alasanCtrl.text = prov.alasan;

    return Scaffold(
      backgroundColor: softPurple,
      body: Column(
        children: [

          const HeaderWidget(title: "Puasa"),

          Expanded(
            child: Center(
              child: Container(
                margin: const EdgeInsets.all(18),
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
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    const Text(
                      "Status Puasa Hari Ini",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: primaryPurple,
                      ),
                    ),

                    const SizedBox(height: 18),

                    /// CHECKBOX PUASA
                    CheckboxListTile(
                      value: prov.puasa,
                      activeColor: primaryPurple,
                      title: const Text("Puasa"),
                      onChanged: (v) {
                        prov.setPuasa(true);
                      },
                    ),

                    /// CHECKBOX TIDAK PUASA
                    CheckboxListTile(
                      value: prov.tidakPuasa,
                      activeColor: primaryPurple,
                      title: const Text("Tidak Puasa"),
                      onChanged: (v) {
                        prov.setPuasa(false);
                      },
                    ),

                    const SizedBox(height: 10),

                    /// FIELD ALASAN (MUNCUL SAAT TIDAK PUASA)
                    if (prov.tidakPuasa)
                      TextField(
                        controller: alasanCtrl,
                        decoration: InputDecoration(
                          labelText: "Alasan tidak puasa",
                          filled: true,
                          fillColor: softPurple,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        onChanged: (val) => prov.setAlasan(val),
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
}