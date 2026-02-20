import 'package:flutter/material.dart';
import '../../model/doa_model.dart';

class DoaDetailPage extends StatelessWidget {
  final Doa doa;
  const DoaDetailPage({super.key, required this.doa});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Doa'),
        backgroundColor: const Color(0xFF5A189A),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(doa.doa, textAlign: TextAlign.center, 
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF5A189A))),
            const SizedBox(height: 30),
            Text(doa.ayat, textAlign: TextAlign.right, 
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Text(doa.latin, style: const TextStyle(fontSize: 16, fontStyle: FontStyle.italic, color: Colors.blueGrey)),
            const Divider(height: 40),
            const Text("Artinya:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 10),
            Text(doa.artinya, style: const TextStyle(fontSize: 16, height: 1.5)),
          ],
        ),
      ),
    );
  }
}