import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:ibadahku/providers/ceramah_provider.dart';
import 'package:ibadahku/providers/infak_provider.dart';
import 'package:ibadahku/providers/ramadhan_report_provider.dart';
import 'package:ibadahku/providers/sholat_provider.dart';
import 'package:ibadahku/view/page/splash.dart';
import 'package:provider/provider.dart';
import 'package:hive_flutter/hive_flutter.dart';

// ===== SHALAT =====
import 'repository/shalat_repository.dart';
import 'viewmodels/shalat_viewmodel.dart';

// ===== CHAT GEMINI =====
import 'package:ibadahku/services/gemini_services.dart';
import 'package:ibadahku/viewmodels/chat_viewmodel.dart';

// ==== DATABASE ====
import 'core/db/database_helper.dart';
import 'providers/puasa_provider.dart';

/// =======================================================
/// MAIN (ULTIMATE STARTUP FIX)
/// =======================================================
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🚀 LOCK FIRST FRAME (ANTI WHITE FLASH)
  WidgetsBinding.instance.deferFirstFrame();

  // INIT DATABASE
  final db = DatabaseHelper.instance;
  await db.database;
  await db.ensurePuasaToday();
  await db.ensureSholatToday();

  // INIT HIVE
  await Hive.initFlutter();
  await Hive.openBox('doaBox');

  runApp(const MyApp());
}

/// ===============================
/// PREMIUM PAGE TRANSITION
/// ===============================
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
    final slideIn = Tween(
      begin: const Offset(1, 0),
      end: Offset.zero,
    ).chain(CurveTween(curve: Curves.easeOutCubic));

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

/// =======================================================
/// APP ROOT
/// =======================================================
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  void initState() {
    super.initState();

    /// 🚀 UNLOCK FRAME SAAT UI SUDAH READY
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WidgetsBinding.instance.allowFirstFrame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [

        /// ===== SHALAT =====
        Provider<ShalatRepository>(
          create: (_) => ShalatRepository(),
        ),
        ChangeNotifierProvider<ShalatViewModel>(
          create: (context) =>
              ShalatViewModel(context.read<ShalatRepository>()),
        ),

        /// ===== GEMINI CHAT =====
        Provider(
          create: (_) =>
              GeminiService('YOUR_API_KEY_HERE'),
        ),
        ChangeNotifierProvider(
          create: (context) =>
              ChatViewModel(context.read<GeminiService>()),
        ),

        /// ===== SQLITE STATE =====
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

              /// GLOBAL PREMIUM TRANSITION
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

            /// ENTRY APP
            home: const SplashPage(),
          );
        },
      ),
    );
  }
}