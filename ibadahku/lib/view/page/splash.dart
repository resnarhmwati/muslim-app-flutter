import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'home.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with TickerProviderStateMixin {

  late AnimationController _logoController;
  late Animation<double> _fade;
  late Animation<double> _scale;

  bool _showLogo = false;

  @override
  void initState() {
    super.initState();

    _logoController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _fade = CurvedAnimation(
      parent: _logoController,
      curve: const Interval(0.2, 1, curve: Curves.easeOut),
    );

    _scale = Tween(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _logoController,
        curve: Curves.easeOutCubic,
      ),
    );

    _start();
  }

  /// preload image supaya ga white flash
@override
void didChangeDependencies() {
  super.didChangeDependencies();
  precacheImage(
    const AssetImage("assets/mosque_bg.png"),
    context,
  );
}

  /// ===============================
  /// START FLOW (SMOOTH VERSION)
  /// ===============================
  Future<void> _start() async {

    /// kasih waktu frame pertama render dulu
    await Future.delayed(const Duration(milliseconds: 200));

    /// tampilkan logo
    if (mounted) {
      setState(() => _showLogo = true);
      _logoController.forward();
    }

    /// permission jalan di background (TIDAK BLOCK UI)
    _handleLocationPermission();

    /// durasi splash
    await Future.delayed(const Duration(milliseconds: 1700));

    if (mounted) {
      _goHome();
    }
  }

  /// ===============================
  /// HANDLE LOCATION PERMISSION
  /// ===============================
  Future<void> _handleLocationPermission() async {

    /// tunggu UI benar-benar ready
    await Future.delayed(const Duration(milliseconds: 400));

    bool serviceEnabled =
        await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission =
        await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      await Geolocator.openAppSettings();
      return;
    }
  }

  /// ===============================
  /// GO HOME
  /// ===============================
  void _goHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const HomePage(),
      ),
    );
  }

  @override
  void dispose() {
    _logoController.dispose();
    super.dispose();
  }

  /// ===============================
  /// UI
  /// ===============================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
  fit: StackFit.expand,
  children: [

    /// BACKGROUND (NO WHITE FRAME)
    Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/mosque_bg.png"),
          fit: BoxFit.fill,
        ),
      ),
    ),

          /// 🔹 LOGO ANIMATION
          Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 500),
              child: _showLogo
                  ? FadeTransition(
                      opacity: _fade,
                      child: ScaleTransition(
                        scale: _scale,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [

                            /// glow effect
                            Container(
                              width: 170,
                              height: 170,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.deepPurple
                                        .withOpacity(0.25),
                                    blurRadius: 40,
                                    spreadRadius: 4,
                                  ),
                                ],
                              ),
                            ),

                            /// logo
                            Image.asset(
                              "assets/splash_logo.png",
                              width: 400,
                            ),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox(),
            ),
          ),
        ],
      ),
    );
  }
}