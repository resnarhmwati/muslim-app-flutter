import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vibration/vibration.dart';
import '../widget/header.dart';

class DzikirPage extends StatefulWidget {
  const DzikirPage({super.key});

  @override
  State<DzikirPage> createState() => _DzikirPageState();
}

class _DzikirPageState extends State<DzikirPage>
    with SingleTickerProviderStateMixin {
  int count = 0;
  int putaran = 0;
  int total = 0;
  int target = 33;

  bool darkMode = false;
  bool silent = false;

  final AudioPlayer _player = AudioPlayer();
  final Random _random = Random();
  late AnimationController _pulse;

  @override
  void initState() {
    super.initState();
    _load();

    /// 🔊 Setup audio Android stabil
    _player.setReleaseMode(ReleaseMode.stop);
    _player.setPlayerMode(PlayerMode.lowLatency);
    _player.setVolume(1.0);

    /// 🔥 TEST AUDIO OTOMATIS (cek bunyi atau error)
    Future.delayed(const Duration(seconds: 1), () async {
      try {
        await _player.play(
          AssetSource('sounds/mixkit-typewriter-soft-click-1125.wav'),
        );
        print("AUDIO TEST SUCCESS");
      } catch (e) {
        print("AUDIO TEST ERROR: $e");
      }
    });

    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 120),
      lowerBound: 0.94,
      upperBound: 1,
    )..forward();
  }

  Future<void> _load() async {
    final sp = await SharedPreferences.getInstance();
    setState(() {
      count = sp.getInt("count") ?? 0;
      putaran = sp.getInt("putaran") ?? 0;
      total = sp.getInt("total") ?? 0;
      darkMode = sp.getBool("dark") ?? false;
      target = sp.getInt("target") ?? 33;
    });
  }

  Future<void> _save() async {
    final sp = await SharedPreferences.getInstance();
    await sp.setInt("count", count);
    await sp.setInt("putaran", putaran);
    await sp.setInt("total", total);
    await sp.setBool("dark", darkMode);
    await sp.setInt("target", target);
  }

  void tambah() async {
    _pulse.reverse().then((_) => _pulse.forward());

    setState(() {
      count++;
      total++;
    });

    /// 🔊 PLAY SOUND RANDOM
    if (!silent) {
      final sounds = [
        'sounds/mixkit-typewriter-soft-click-1125.wav',
      ];
      _player.play(AssetSource(sounds[_random.nextInt(sounds.length)]));
    }

    if (await Vibration.hasVibrator() ?? false) {
      Vibration.vibrate(duration: 15);
    }

    /// 🎯 TARGET TERCAPAI
    if (count == target) {
      setState(() {
        putaran++;
        count = 0;
      });

      if (!silent) {
        _player.play(AssetSource('sounds/mixkit-on-or-off-light-switch-tap-2585.wav'));
      }

      if (await Vibration.hasVibrator() ?? false) {
        Vibration.vibrate(duration: 80);
      }
    }

    _save();
  }

  void reset() {
    setState(() {
      count = 0;
      putaran = 0;
      total = 0;
    });
    _save();
  }

  @override
  void dispose() {
    _player.dispose();
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bg = darkMode
        ? const Color(0xFF0D0B1A)
        : const Color(0xFFF4F0FF);

    return Scaffold(
      backgroundColor: bg,
      body: Column(
        children: [
          const HeaderWidget(title: "Tasbih Pro Max Elite"),

          const SizedBox(height: 20),

          /// STATS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: darkMode
                    ? Colors.white.withOpacity(0.05)
                    : Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _stat("Putaran", putaran),
                  _stat("Total", total),
                  _stat("Target", target),
                ],
              ),
            ),
          ),

          const SizedBox(height: 40),

          /// BUTTON TASBIH
          Expanded(
            child: Center(
              child: ScaleTransition(
                scale: _pulse,
                child: GestureDetector(
                  onTap: tambah,
                  child: Container(
                    height: 220,
                    width: 220,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF6A1B9A),
                          Color(0xFF9D4EDD),
                          Color(0xFFC77DFF),
                        ],
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      "$count",
                      style: const TextStyle(
                        fontSize: 70,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          /// CONTROLS
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [33, 100, 300, 1000]
                .map(
                  (e) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 6),
                    child: ChoiceChip(
                      label: Text(e.toString()),
                      selected: target == e,
                      onSelected: (_) {
                        setState(() => target = e);
                        _save();
                      },
                    ),
                  ),
                )
                .toList(),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: reset,
            child: const Text("Reset"),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _stat(String title, int value) {
    return Column(
      children: [
        Text(title),
        Text(
          value.toString(),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF7B2CBF),
          ),
        ),
      ],
    );
  }
}