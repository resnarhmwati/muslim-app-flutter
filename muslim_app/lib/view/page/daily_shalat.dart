import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

import 'package:muslim_app/view/widget/header.dart';
import '../../viewmodels/shalat_viewmodel.dart';

class DailyShalatPage extends StatefulWidget {
  const DailyShalatPage({super.key});

  @override
  State<DailyShalatPage> createState() => _DailyShalatPageState();
}

class _DailyShalatPageState extends State<DailyShalatPage> {
  int cityId = 1206;

  late PageController _pageController;
  final DateTime baseDate = DateTime.now();
  final int initialPage = 10000;

  Timer? _timer;
  Duration remaining = Duration.zero;
  String nextPrayerName = '-';

  DateTime selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    selectedDate = baseDate;
    _pageController = PageController(initialPage: initialPage);

    _detectLocationAndLoadSchedule(); // 🔥 GPS
    _startTimer();
  }

  /// ================= GPS =================
  Future<void> _detectLocationAndLoadSchedule() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return;

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return;
      }
      if (permission == LocationPermission.deniedForever) return;

      final pos = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.medium);

      final placemarks =
          await placemarkFromCoordinates(pos.latitude, pos.longitude);

      if (placemarks.isEmpty) return;

      final place = placemarks.first;
      final city =
          place.locality ??
          place.subAdministrativeArea ??
          place.administrativeArea ??
          '';

      final mapped = _mapCityToId(city);
      if (mapped != null) cityId = mapped;

      _loadMonth(selectedDate);
    } catch (_) {}
  }

  int? _mapCityToId(String city) {
    city = city.toLowerCase();

    if (city.contains('jakarta')) return 1301;
    if (city.contains('bandung')) return 1206;
    if (city.contains('cianjur')) return 1206; // fallback terdekat
    if (city.contains('surabaya')) return 1501;
    if (city.contains('bekasi')) return 1207;
    if (city.contains('bogor')) return 1205;
    if (city.contains('depok')) return 1209;
    if (city.contains('tangerang')) return 1208;

    return null;
  }

  /// ================= LOAD JADWAL =================
  void _loadMonth(DateTime date) {
    Future.microtask(() {
      context.read<ShalatViewModel>().fetchMonthlySchedule(
            cityId: cityId,
            year: date.year,
            month: date.month,
          );
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateCountdown(selectedDate);
    });
  }

  /// ================= SAFE PARSE JAM =================
  DateTime? _parse(String? t, DateTime base) {
    if (t == null || !t.contains(':')) return null;
    try {
      final p = t.split(':');
      return DateTime(base.year, base.month, base.day,
          int.parse(p[0]), int.parse(p[1]));
    } catch (_) {
      return null;
    }
  }

  /// ================= COUNTDOWN 24 JAM =================
  void _updateCountdown(DateTime date) {
    final vm = context.read<ShalatViewModel>();
    if (vm.schedules.isEmpty) return;

    final now = DateTime.now();

    final todayData = vm.schedules.where((d) {
      final clean = d.tanggal.contains(',')
          ? d.tanggal.split(',').last.trim()
          : d.tanggal.trim();

      final parts = clean.contains('-') ? clean.split('-') : clean.split('/');

      try {
        DateTime parsed = clean.contains('-')
            ? DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]))
            : DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));

        return parsed.year == date.year &&
            parsed.month == date.month &&
            parsed.day == date.day;
      } catch (_) {
        return false;
      }
    }).toList();

    if (todayData.isEmpty) return;
    final d = todayData.first;

    final prayers = {
      'Subuh': d.subuh,
      'Dzuhur': d.dzuhur,
      'Ashar': d.ashar,
      'Maghrib': d.maghrib,
      'Isya': d.isya,
    };

    DateTime? target;
    String? targetName;

    for (final e in prayers.entries) {
      final dt = _parse(e.value, date);
      if (dt != null && dt.isAfter(now)) {
        target = dt;
        targetName = e.key;
        break;
      }
    }

    /// Jika semua lewat → Subuh BESOK
    if (target == null) {
      final tomorrow = date.add(const Duration(days: 1));
      final tomorrowData = vm.schedules.where((d) {
        final clean = d.tanggal.contains(',')
            ? d.tanggal.split(',').last.trim()
            : d.tanggal.trim();

        final parts = clean.contains('-') ? clean.split('-') : clean.split('/');

        try {
          DateTime parsed = clean.contains('-')
              ? DateTime(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]))
              : DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));

          return parsed.year == tomorrow.year &&
              parsed.month == tomorrow.month &&
              parsed.day == tomorrow.day;
        } catch (_) {
          return false;
        }
      }).toList();

      if (tomorrowData.isNotEmpty) {
        final dt = _parse(tomorrowData.first.subuh, tomorrow);
        if (dt != null) {
          target = dt;
          targetName = 'Subuh';
        }
      }
    }

    if (target == null) return;

    final diff = target.difference(now);

    if (mounted) {
      setState(() {
        remaining = diff.isNegative ? Duration.zero : diff;
        nextPrayerName = targetName ?? '-';
      });
    }
  }

  String _format(Duration d) {
    String two(int n) => n.toString().padLeft(2, '0');
    return "${two(d.inHours)}:${two(d.inMinutes.remainder(60))}:${two(d.inSeconds.remainder(60))}";
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  /// ================= UI KAMU (TIDAK DIUBAH) =================
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ShalatViewModel>();
    final primaryColor = Colors.deepPurple;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F0FF),
      body: Column(
        children: [
          const HeaderWidget(title: "Waktu Sholat"),
          Expanded(
            child: Stack(
              children: [
                PageView.builder(
                  controller: _pageController,
                  physics: const BouncingScrollPhysics(),
                  onPageChanged: (i) {
                    selectedDate =
                        baseDate.add(Duration(days: i - initialPage));
                    _updateCountdown(selectedDate);
                  },
                  itemBuilder: (context, index) {
                    final date =
                        baseDate.add(Duration(days: index - initialPage));

                    final hari = [
                      'Senin','Selasa','Rabu','Kamis','Jumat','Sabtu','Minggu'
                    ][date.weekday - 1];

                    final bulan = [
                      '',
                      'Januari','Februari','Maret','April','Mei','Juni',
                      'Juli','Agustus','September','Oktober','November','Desember'
                    ];

                    final todayData = vm.schedules.where((d) {
                      final clean = d.tanggal.contains(',')
                          ? d.tanggal.split(',').last.trim()
                          : d.tanggal.trim();

                      final parts = clean.contains('-')
                          ? clean.split('-')
                          : clean.split('/');

                      try {
                        DateTime parsed = clean.contains('-')
                            ? DateTime(int.parse(parts[0]), int.parse(parts[1]),
                                int.parse(parts[2]))
                            : DateTime(int.parse(parts[2]), int.parse(parts[1]),
                                int.parse(parts[0]));

                        return parsed.year == date.year &&
                            parsed.month == date.month &&
                            parsed.day == date.day;
                      } catch (_) {
                        return false;
                      }
                    }).toList();

                    if (todayData.isEmpty) {
                      return const Center(child: Text('Data tidak tersedia'));
                    }

                    final d = todayData.first;

                    return Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.chevron_left),
                                color: primaryColor,
                                onPressed: () => _pageController.previousPage(
                                  duration: const Duration(milliseconds: 250),
                                  curve: Curves.ease,
                                ),
                              ),
                              Text(
                                '$hari, ${date.day} ${bulan[date.month]} ${date.year}',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: primaryColor,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.chevron_right),
                                color: primaryColor,
                                onPressed: () => _pageController.nextPage(
                                  duration: const Duration(milliseconds: 250),
                                  curve: Curves.ease,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          /// COUNTDOWN CARD
                          Container(
                            width: double.infinity,
                            height: 140,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(18),
                              image: const DecorationImage(
                                image: AssetImage('assets/mosque_bg.png'),
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                gradient: LinearGradient(
                                  colors: [
                                    primaryColor.withOpacity(0.8),
                                    Colors.black.withOpacity(0.5),
                                  ],
                                ),
                              ),
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _format(remaining),
                                    style: const TextStyle(
                                      fontSize: 36,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Menjelang $nextPrayerName',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 16,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          _item('Subuh', d.subuh, primaryColor),
                          _item('Dzuhur', d.dzuhur, primaryColor),
                          _item('Ashar', d.ashar, primaryColor),
                          _item('Maghrib', d.maghrib, primaryColor),
                          _item('Isya', d.isya, primaryColor),
                        ],
                      ),
                    );
                  },
                ),
                if (vm.isLoading)
                  const Center(child: CircularProgressIndicator()),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _item(String name, String time, Color themeColor) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                name,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            Text(
              time,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: themeColor,
              ),
            ),
          ],
        ),
        const Divider(height: 22, thickness: 0.5),
      ],
    );
  }
}