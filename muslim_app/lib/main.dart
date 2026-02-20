import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:muslim_app/providers/ceramah_provider.dart';
import 'package:muslim_app/providers/infak_provider.dart';
import 'package:muslim_app/providers/ramadhan_report_provider.dart';
import 'package:muslim_app/providers/sholat_provider.dart';
import 'package:muslim_app/view/page/ceramah.dart';
import 'package:muslim_app/view/page/ibadah.dart';
import 'package:muslim_app/view/page/infak.dart';
import 'package:muslim_app/view/page/puasa.dart';
import 'package:muslim_app/view/page/ramadhan_report.dart';
import 'package:muslim_app/view/page/sholat_page.dart';
import 'package:provider/provider.dart';

// ===== SHALAT =====
import 'repository/shalat_repository.dart';
import 'viewmodels/shalat_viewmodel.dart';
import 'package:muslim_app/view/page/daily_shalat.dart';
import 'package:muslim_app/view/page/shalat.dart';

// ===== CHAT GEMINI =====
import 'package:muslim_app/services/gemini_services.dart';
import 'package:muslim_app/view/page/chat.dart';
import 'package:muslim_app/viewmodels/chat_viewmodel.dart';

// ===== PAGE UTAMA =====
import 'package:muslim_app/view/page/home.dart';
import 'view/page/surah_list.dart';

// ==== DATABASE ====
import 'core/db/database_helper.dart';
import 'providers/puasa_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final db = DatabaseHelper.instance;

  await db.database;

  /// AUTO INSERT DATA HARI INI
  await db.ensurePuasaToday();
  await db.ensureSholatToday();

  runApp(const MyApp());
}

//
// ===============================
// PREMIUM PAGE TRANSITION
// ===============================
// Slide + Depth (Parallax)
//
class PremiumPageTransition extends PageTransitionsBuilder {
  const PremiumPageTransition();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    // Halaman baru masuk dari kanan
    final slideIn = Tween(
      begin: const Offset(1, 0),
      end: Offset.zero,
    ).chain(CurveTween(curve: Curves.easeOutCubic));

    // Halaman lama geser sedikit ke kiri (depth)
    final slideOut = Tween(
      begin: Offset.zero,
      end: const Offset(-0.12, 0),
    ).chain(CurveTween(curve: Curves.easeOutCubic));

    return SlideTransition(
      position: animation.drive(slideIn),
      child: SlideTransition(
        position: secondaryAnimation.drive(slideOut),
        child: child,
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // ===== SHALAT PROVIDER =====
        Provider<ShalatRepository>(
          create: (_) => ShalatRepository(),
        ),
        ChangeNotifierProvider<ShalatViewModel>(
          create: (context) => ShalatViewModel(
            context.read<ShalatRepository>(),
          ),
        ),

        // ===== GEMINI CHAT PROVIDER =====
        Provider(
          create: (_) =>
              GeminiService('AIzaSyBc-jFaGoCjVJOzFbGY4iPn5AqasoMYg54'),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              ChatViewModel(context.read<GeminiService>()),
        ),
         /// ===============================
        /// SQLITE STATE (IBADAH RAMADHAN)
        /// ===============================
        ChangeNotifierProvider(create: (_) => PuasaProvider()),
        ChangeNotifierProvider(create: (_) => SholatProvider()),
        ChangeNotifierProvider(create: (_) => InfakProvider()),
        ChangeNotifierProvider(create: (_) => CeramahProvider()),
        ChangeNotifierProvider(create: (_) => RamadhanReportProvider()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Muslim App',

            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: const Color.fromARGB(255, 224, 52, 212),
              ),
              useMaterial3: true,

              /// ===============================
              /// GLOBAL PREMIUM TRANSITION
              /// ===============================
              pageTransitionsTheme: const PageTransitionsTheme(
                builders: {
                  TargetPlatform.android: PremiumPageTransition(),
                  TargetPlatform.iOS: PremiumPageTransition(),
                  TargetPlatform.windows: PremiumPageTransition(),
                  TargetPlatform.macOS: PremiumPageTransition(),
                  TargetPlatform.linux: PremiumPageTransition(),
                },
              ),
            ),
            

            // ===== ENTRY KE HOME =====
            home: HomePage(),
          );
        },
      ),
    );
  }
}