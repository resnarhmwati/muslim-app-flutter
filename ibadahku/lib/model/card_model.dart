// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:ibadahku/config/app_asset.dart';
import 'package:ibadahku/view/page/asmaul_husna.dart';
import 'package:ibadahku/view/page/daily_shalat.dart';
import 'package:ibadahku/view/page/doa_list.dart';
import 'package:ibadahku/view/page/dzikir.dart';
import 'package:ibadahku/view/page/qiblat.dart';
import 'package:ibadahku/view/page/qiblat_intro.dart';
import 'package:ibadahku/view/page/shalat.dart';
import 'package:ibadahku/view/page/surah_list.dart';

class CardModel {
  final String img;
  final String nama;
  final Widget? page; // 👈 jadi nullable

  CardModel({
    required this.img,
    required this.nama,
    this.page, // 👈 tidak required
  });
}

final List<CardModel> itemMenu = [
  CardModel(
    img: AppAssets.quran,
    nama: "Al-Qur'an",
    page: const SurahListPage(),
  ),
  CardModel(
    img: AppAssets.sholat,
    nama: 'Jadwal Sholat',
    page: DailyShalatPage(),
  ),
  CardModel(
    img: AppAssets.doaharian,
    nama: 'Doa Harian',
    page: DoaListPage(),
  ),
  CardModel(
    img: AppAssets.dzikir,
    nama: 'Tasbih Digital',
    page: DzikirPage(),
  ),
  CardModel(
    img: AppAssets.asmaulhusna,
    nama: 'Asmaul Husna',
    page: const AsmaulHusnaPage(),
  ),
  CardModel(
    img: AppAssets.kiblat,
    nama: 'Arah Kiblat',
    page: QiblaIntroPage(),
  ),
];