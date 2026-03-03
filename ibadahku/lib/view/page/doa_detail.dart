import 'package:flutter/material.dart';
import '../../model/doa_model.dart';
import '../widget/header.dart';

class DoaDetailPage extends StatelessWidget {
  final Doa doa;
  const DoaDetailPage({super.key, required this.doa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
      body: Column(
        children: [
          HeaderWidget(title: doa.doa),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // ================= ARAB =================
                  Text(
                    doa.ayat,
                    textAlign: TextAlign.right,
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'ArabQuran',
                      height: 1.9,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 28),

                  const Divider(thickness: 0.6, color: Colors.black26),

                  const SizedBox(height: 20),

                  // ================= LATIN =================
                  const Text(
                    "Latin",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    doa.latin,
                    style: const TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      height: 1.6,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // ================= ARTI =================
                  const Text(
                    "Artinya",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    doa.artinya,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.7,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}