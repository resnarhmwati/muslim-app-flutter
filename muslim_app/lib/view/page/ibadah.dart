import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '/../providers/puasa_provider.dart';
import '/../providers/sholat_provider.dart';
import '/../providers/infak_provider.dart';
import '/../providers/ceramah_provider.dart';

import '../widget/header.dart';
import 'puasa.dart';
import 'sholat_page.dart';
import 'infak.dart';
import 'ceramah.dart';
import 'ramadhan_report.dart';

const primaryPurple = Color(0xFF7E57C2);
const softPurple = Color(0xFFF3E5F5);

class DashboardIbadahPage extends StatefulWidget {
  const DashboardIbadahPage({super.key});

  @override
  State<DashboardIbadahPage> createState() => _DashboardIbadahPageState();
}

class _DashboardIbadahPageState extends State<DashboardIbadahPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<PuasaProvider>().loadToday();
      context.read<SholatProvider>().loadToday();
      context.read<InfakProvider>().load();
      context.read<CeramahProvider>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final puasa = context.watch<PuasaProvider>();
    final sholat = context.watch<SholatProvider>();
    final infak = context.watch<InfakProvider>();
    final ceramah = context.watch<CeramahProvider>();

    return Scaffold(
      backgroundColor: softPurple,
      body: Column(
        children: [

          const HeaderWidget(title: "Dashboard Ibadah"),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [

                /// ================= PUASA =================
                _dashboardCard(
                  title: "Puasa Hari Ini",
                  value: puasa.puasa
                      ? "Sedang Puasa 🤲"
                      : "Tidak Puasa",
                  icon: Icons.nightlight_round,
                  onTap: () => _go(const PuasaPage()),
                ),

                /// ================= SHOLAT =================
                _dashboardCard(
                  title: "Progress Sholat",
                  value:
                      "${sholat.totalDone} / ${sholat.totalSholat} Sholat",
                  icon: Icons.mosque,
                  onTap: () => _go(const SholatPage()),
                ),

                /// ================= INFAK =================
                _dashboardCard(
                  title: "Total Infak Bulan Ini",
                  value: "Rp ${infak.total}",
                  icon: Icons.volunteer_activism,
                  onTap: () => _go(const InfakPage()),
                ),

                /// ================= CERAMAH =================
                _dashboardCard(
                  title: "Ceramah Tersimpan",
                  value: "${ceramah.list.length} Ceramah",
                  icon: Icons.menu_book,
                  onTap: () => _go(const CeramahPage()),
                ),

                /// ================= LAPORAN RAMADHAN (BARU) =================
                _dashboardCard(
                  title: "Laporan Ramadhan",
                  value: "Lihat Statistik & 30 Hari Ibadah",
                  icon: Icons.bar_chart_rounded,
                  onTap: () => _go(const RamadhanReportPage()),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dashboardCard({
    required String title,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 5),
            )
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: softPurple,
              child: Icon(icon, color: primaryPurple),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style:
                        const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16),
          ],
        ),
      ),
    );
  }

  void _go(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }
}