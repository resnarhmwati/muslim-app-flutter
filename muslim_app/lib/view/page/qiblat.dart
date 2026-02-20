import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';

class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});

  @override
  State<QiblaPage> createState() => _QiblaPageState();
}

class _QiblaPageState extends State<QiblaPage> {
  double? _heading;
  double _qibla = 295;

  @override
  void initState() {
    super.initState();
    _startCompass();
    _updateGps();
  }

  void _startCompass() {
    FlutterCompass.events?.listen((event) {
      if (event.heading == null) return;
      setState(() => _heading = event.heading);
    });
  }

  Future<void> _updateGps() async {
    try {
      LocationPermission p = await Geolocator.checkPermission();
      if (p == LocationPermission.denied) {
        await Geolocator.requestPermission();
      }

      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
      );

      _qibla = _calculateQibla(pos.latitude, pos.longitude);
      setState(() {});
    } catch (_) {}
  }

  double _calculateQibla(double lat, double lng) {
    const kaabaLat = 21.4225;
    const kaabaLng = 39.8262;

    final dLon = (kaabaLng - lng) * (pi / 180);
    final y = sin(dLon) * cos(kaabaLat * pi / 180);
    final x = cos(lat * pi / 180) * sin(kaabaLat * pi / 180) -
        sin(lat * pi / 180) * cos(kaabaLat * pi / 180) * cos(dLon);

    final bearing = atan2(y, x) * 180 / pi;
    return (bearing + 360) % 360;
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7B2CBF);

    final heading = _heading ?? 0;
    final ringAngle = -heading * pi / 180;
    final needleAngle = (_qibla - heading) * pi / 180;

    return Scaffold(
      backgroundColor: const Color(0xffF4F5F9),
      appBar: AppBar(
        title: const Text("Arah Kiblat"),
        backgroundColor: purple,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// ===== COMPASS BESAR =====
            SizedBox(
              width: 500,
              height: 500,
              child: Stack(
                alignment: Alignment.center,
                children: [

                  /// RING
                  Transform.rotate(
                    angle: ringAngle,
                    child: Image.asset(
                      'assets/compass_ring_big.png',
                      width: 500,
                    ),
                  ),

                  /// NEEDLE + KABAH
                  Transform.rotate(
                    angle: needleAngle,
                    child: Image.asset(
                      'assets/needle_with_kabah.png',
                      width: 170,
                    ),
                  ),
                ],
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
              "${_qibla.toStringAsFixed(1)}°",
              style: const TextStyle(fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }
}