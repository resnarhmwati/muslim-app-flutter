import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '/../providers/sholat_provider.dart';
import '../widget/header.dart';

const primaryPurple = Color(0xFF7E57C2);
const softPurple = Color(0xFFF3E5F5);

class SholatPage extends StatefulWidget {
  const SholatPage({super.key});

  @override
  State<SholatPage> createState() => _SholatPageState();
}

class _SholatPageState extends State<SholatPage> {
  @override
  void initState() {
    super.initState();
    context.read<SholatProvider>().loadToday();
  }

  @override
  Widget build(BuildContext context) {
    final prov = context.watch<SholatProvider>();

    return Scaffold(
      backgroundColor: softPurple,
      body: Column(
        children: [

          const HeaderWidget(title: "Sholat"),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [

                /// ===== PROGRESS =====
                _progressCard(prov),

                const SizedBox(height: 16),

                /// ===== WAJIB =====
                _sectionTitle("Sholat Wajib"),
                _card([
                  _item(prov, "subuh", "Subuh"),
                  _item(prov, "dzuhur", "Dzuhur"),
                  _item(prov, "ashar", "Ashar"),
                  _item(prov, "maghrib", "Maghrib"),
                  _item(prov, "isya", "Isya"),
                ]),

                const SizedBox(height: 16),

                /// ===== SUNNAH =====
                _sectionTitle("Sholat Sunnah"),
                _card([
                  _item(prov, "dhuha", "Dhuha"),
                  _item(prov, "tahajud", "Tahajud"),
                  _item(prov, "witir", "Witir"),
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ===============================
  /// PROGRESS CARD
  /// ===============================
  Widget _progressCard(SholatProvider prov) {
    final done = prov.totalDone;
    final total = prov.totalSholat;
    final percent = total == 0 ? 0.0 : done / total;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: _box(),
      child: Column(
        children: [
          const Text(
            "Progress Sholat Hari Ini",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: primaryPurple,
            ),
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: percent,
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
            backgroundColor: Colors.grey.shade200,
            valueColor:
                const AlwaysStoppedAnimation(primaryPurple),
          ),
          const SizedBox(height: 8),
          Text("$done / $total Sholat"),
        ],
      ),
    );
  }

  /// ===============================
  /// CHECKBOX ITEM
  /// ===============================
  Widget _item(SholatProvider prov, String key, String label) {
    return CheckboxListTile(
      value: prov.sholat[key] == 1,
      activeColor: primaryPurple,
      title: Text(label),
      onChanged: (v) => prov.toggle(key),
    );
  }

  /// ===============================
  /// CARD WRAPPER
  /// ===============================
  Widget _card(List<Widget> children) {
    return Container(
      decoration: _box(),
      child: Column(children: children),
    );
  }

  /// ===============================
  /// SECTION TITLE
  /// ===============================
  Widget _sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: primaryPurple,
        ),
      ),
    );
  }

  /// ===============================
  /// BOX STYLE
  /// ===============================
  BoxDecoration _box() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 5),
        )
      ],
    );
  }
}
