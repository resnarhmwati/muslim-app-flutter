import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import '../widget/header.dart'; // ← IMPORT HEADER

class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});

  @override
  State<QiblaPage> createState() => _QiblaPageState();
}

class _QiblaPageState extends State<QiblaPage> {
  double? _heading;

  @override
  void initState() {
    super.initState();
    _startCompass();
  }

  void _startCompass() {
    FlutterCompass.events?.listen((event) {
      if (event.heading == null) return;
      setState(() => _heading = event.heading);
    });
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7B2CBF);

    final heading = _heading ?? 0;

    /// OFFSET 295° karena jarum di gambar sudah mengarah kiblat
    final angle = -(heading - 295) * pi / 180;

    return Scaffold(
      backgroundColor: const Color(0xffF4F5F9),
      body: Column(
        children: [

          /// ===== HEADER PREMIUM =====
          const HeaderWidget(title: "Arah Kiblat"),

          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  /// ===== COMPASS =====
                  SizedBox(
                    width: 400,
                    height: 400,
                    child: Transform.rotate(
                      angle: angle,
                      child: Image.asset(
                        'assets/compass_ring_big.png',
                        width: 400,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  Text(
                    "Arah Kiblat",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: purple,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "${heading.toStringAsFixed(1)}°",
                    style: const TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}