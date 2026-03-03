import 'dart:async';
import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'qiblat.dart';

class QiblaIntroPage extends StatefulWidget {
  const QiblaIntroPage({super.key});

  @override
  State<QiblaIntroPage> createState() => _QiblaIntroPageState();
}

class _QiblaIntroPageState extends State<QiblaIntroPage>
    with TickerProviderStateMixin {

  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<double> _scale;
  late Animation<double> _rotate;

  @override
  void initState() {
    super.initState();

    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));

    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );

    _scale = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _rotate = Tween<double>(begin: 0, end: 2 * math.pi).animate(
      CurvedAnimation(parent: _controller, curve: Curves.linear),
    );

    _controller.forward();

    Timer(const Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const QiblaPage()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7B2CBF);
    const softPurple = Color(0xFFF3E5F5);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [softPurple, purple],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: FadeTransition(
            opacity: _fade,
            child: ScaleTransition(
              scale: _scale,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  /// ICON ANIMASI ∞
                  AnimatedBuilder(
                    animation: _rotate,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _rotate.value,
                        child: const Icon(
                          Icons.all_inclusive,
                          size: 90,
                          color: Colors.white,
                        ),
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    "Kalibrasi Kompas",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Gerakkan ponsel membentuk angka 8",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}