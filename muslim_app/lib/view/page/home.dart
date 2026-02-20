import 'dart:async';
import 'package:flutter/material.dart';
import 'package:muslim_app/view/page/ibadah.dart';
import 'package:provider/provider.dart';
import 'package:muslim_app/viewmodels/shalat_viewmodel.dart';
import 'package:muslim_app/model/card_model.dart';
import 'package:muslim_app/view/page/more.dart';
import 'package:muslim_app/view/page/chat.dart';
import '../widget/card.dart';
import '../widget/footer.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:muslim_app/providers/sholat_provider.dart';
import 'package:muslim_app/providers/puasa_provider.dart';
import 'package:muslim_app/providers/ceramah_provider.dart';
import 'package:muslim_app/providers/infak_provider.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: _index == 0 ? const _HomeContent() : const MorePage(),
      bottomNavigationBar: PremiumFooter(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}

class _HomeContent extends StatefulWidget {
  const _HomeContent({super.key});

  @override
  State<_HomeContent> createState() => _HomeContentState();
}

class _HomeContentState extends State<_HomeContent> {
  /// ================= STATE =================
  String nextPrayerTime = '--:--';
  String nextPrayerName = '-';
  String cityName = '';

  int cityId = 1206;
  Timer? _timer;
  Duration remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _detectLocationAndLoadSchedule(); // GPS AUTO
    _startTimer();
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
      _updateCountdown();
    });
  }

  /// ================= GPS DETECT =================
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
          place.subLocality ??
          place.administrativeArea ??
          '';

      final mapped = _mapCityToId(city);
      if (mapped != null) cityId = mapped;

      if (mounted) {
        setState(() {
          cityName = city.isEmpty ? "Lokasi aktif" : city;
        });
      }

      _loadMonth(DateTime.now());
    } catch (e) {
      debugPrint("GPS ERROR: $e");
    }
  }

  int? _mapCityToId(String city) {
    city = city.toLowerCase();

    if (city.contains('jakarta')) return 1301;
    if (city.contains('bandung')) return 1206;
    if (city.contains('surabaya')) return 1501;
    if (city.contains('bekasi')) return 1207;
    if (city.contains('bogor')) return 1205;
    if (city.contains('depok')) return 1209;
    if (city.contains('tangerang')) return 1208;
    if (city.contains('cianjur')) return 1206; // fallback terdekat

    return null;
  }

  /// ================= SAFE PARSE JAM =================
  DateTime? _parseTime(String? t, DateTime base) {
    if (t == null || !t.contains(':')) return null;
    try {
      final p = t.split(':');
      return DateTime(
        base.year,
        base.month,
        base.day,
        int.parse(p[0]),
        int.parse(p[1]),
      );
    } catch (_) {
      return null;
    }
  }

  /// ================= COUNTDOWN 24 JAM =================
  void _updateCountdown() {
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

        return parsed.year == now.year &&
            parsed.month == now.month &&
            parsed.day == now.day;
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
      final dt = _parseTime(e.value, now);
      if (dt != null && dt.isAfter(now)) {
        target = dt;
        targetName = e.key;
        nextPrayerTime = e.value ?? '--:--';
        break;
      }
    }

    /// Jika semua lewat → Subuh BESOK
    if (target == null) {
      final tomorrow = now.add(const Duration(days: 1));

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
        final subuh = tomorrowData.first.subuh;
        final dt = _parseTime(subuh, tomorrow);
        if (dt != null) {
          target = dt;
          targetName = 'Subuh';
          nextPrayerTime = subuh ?? '--:--';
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ShalatViewModel>();

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xffF5F5F5),
      extendBodyBehindAppBar: true,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(50),
        child: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xAA6A1B9A), Color(0x006A1B9A)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: AppBar(
            centerTitle: true,
            elevation: 0,
            backgroundColor: Colors.transparent,
            title: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.mosque_rounded, size: 22, color: Color(0xFFE6D9FF)),
                SizedBox(width: 8),
                Text(
                  'Muslim App',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.5,
                    color: Color(0xFFF3E8FF),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          /// 🔹 Background Gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF7E2FA9), Color(0xFFAEA5E7)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          /// 🔹 Siluet Masjid
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Opacity(
              opacity: 0.12,
              child: Image.asset(
                'assets/mosque.png',
                height: 220,
                fit: BoxFit.cover,
              ),
            ),
          ),

          /// 🔹 Countdown Jam Sholat di atas siluet masjid
Positioned(
  top: 40,
  left: 16,
  right: 16,
  child: Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 40),
    child: Column(
      children: [

        /// 🔹 NAMA KOTA
        if (cityName.isNotEmpty)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on,
                  size: 14, color: Colors.white70),
              const SizedBox(width: 4),
              Text(
                cityName,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.white70,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

        const SizedBox(height: 6),

        /// 🔹 COUNTDOWN
        Text(
          _format(remaining),
          style: const TextStyle(
            fontSize: 36,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),

        const SizedBox(height: 4),

        /// 🔹 SHOLAT BERIKUTNYA
        Text(
          'Menjelang $nextPrayerName • $nextPrayerTime',
          style: const TextStyle(
            fontSize: 16,
            color: Colors.white70,
          ),
        ),
      ],
    ),
  ),
),


          /// 🔹 Content
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 150), // spasi ke bawah siluet & countdown

                  /// 🔹 Grid Menu
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 16),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(26),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: itemMenu.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 0.72,
                      ),
                      itemBuilder: (context, index) {
                        final item = itemMenu[index];

                        return CardHome(
                                                img: item.img,
                                                nama: item.nama,
                                                page: item.page,
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  Consumer3<PuasaProvider, SholatProvider, InfakProvider>(
  builder: (context, puasa, sholat, infak, _) {
    final puasaText = puasa.puasa ? "Puasa ✔" : "Tidak Puasa";
    final sholatText =
        "Sholat ${sholat.totalDone}/${sholat.totalSholat}";
    final infakText = "Infak Rp ${infak.total}";

    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const DashboardIbadahPage()),
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF8E24AA), Color(0xFF5E35B1)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withOpacity(0.35),
              blurRadius: 18,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            /// ICON GLASS
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.insights_rounded,
                color: Colors.white,
                size: 28,
              ),
            ),

            const SizedBox(width: 16),

            /// TEXT + STATUS REALTIME
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Dashboard Ibadah",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),

                  /// STATUS REALTIME
                  Text(
                    "$puasaText • $sholatText • $infakText",
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: Colors.white70,
              size: 16,
            ),
          ],
        ),
      ),
    );
  },
),

const SizedBox(height: 12),

                  /// 🔹 Card AI
InkWell(
  borderRadius: BorderRadius.circular(22),
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChatScreen()),
    );
  },
  child: Container(
    margin: const EdgeInsets.symmetric(horizontal: 16),
    padding: const EdgeInsets.all(20),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [Color(0xFF7B2CBF), Color(0xFF9D4EDD)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      borderRadius: BorderRadius.circular(22),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.2),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: const Row(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: Colors.white24,
          child: Icon(Icons.menu_book_rounded,
              color: Colors.white, size: 28),
        ),
        SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "AI Sahabat Muslim",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600),
              ),
              SizedBox(height: 6),
              Text(
                "Tanya AI seputar Islam lebih jauh!",
                style: TextStyle(
                    color: Colors.white70, fontSize: 13),
              ),
            ],
          ),
        ),
        
        Icon(Icons.arrow_forward_ios_rounded,
            color: Colors.white70, size: 16),
      ],
    ),
    
  ),
)

                ],
              ),
            ),
          ),

          if (vm.isLoading) const Center(child: CircularProgressIndicator()),
        ],
      ),
    );
  }
}