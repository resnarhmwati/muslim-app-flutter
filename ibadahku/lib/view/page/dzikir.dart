import 'package:flutter/material.dart';
import '../widget/header.dart';

class DzikirPage extends StatefulWidget {
  const DzikirPage({super.key});

  @override
  State<DzikirPage> createState() => _DzikirPageState();
}

class _DzikirPageState extends State<DzikirPage> {
  int count = 0;
  int putaran = 0;

  void tambahDzikir() {
    setState(() {
      count++;
      if (count == 33) {
        putaran++;
        count = 0;
      }
    });
  }

  void resetDzikir() {
    setState(() {
      count = 0;
      putaran = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E8FF),
      body: Column(
        children: [
          const HeaderWidget(title: "Tasbih Digital"),

          const SizedBox(height: 40),

          /// PUTARAN
          Text(
            "Putaran: $putaran",
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF7B2CBF),
            ),
          ),

          const SizedBox(height: 40),

          /// BULAT DZIKIR
          Expanded(
            child: Center(
              child: GestureDetector(
                onTap: tambahDzikir,
                child: Container(
                  height: 230,
                  width: 230,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF7B2CBF),
                        Color(0xFF9D4EDD),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.purple.withOpacity(0.3),
                        blurRadius: 25,
                        offset: const Offset(0, 15),
                      ),
                    ],
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    "$count",
                    style: const TextStyle(
                      fontSize: 65,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ),

          /// RESET BUTTON
          Padding(
            padding: const EdgeInsets.only(bottom: 40),
            child: ElevatedButton(
              onPressed: resetDzikir,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7B2CBF),
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Reset",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}