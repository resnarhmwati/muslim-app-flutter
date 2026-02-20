// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:muslim_app/config/app_asset.dart';
import 'package:muslim_app/view/page/asmaul_husna.dart';
import 'package:muslim_app/view/page/daily_shalat.dart';
import 'package:muslim_app/view/page/doa_list.dart';
import 'package:muslim_app/view/page/dzikir.dart';
import 'package:muslim_app/view/page/qiblat.dart';
import 'package:muslim_app/view/page/shalat.dart';
import 'package:muslim_app/view/page/surah_list.dart';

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
    page: QiblaPage(),
  ),
];