import 'package:flutter/material.dart';

class InformasiPage extends StatelessWidget {
  const InformasiPage({super.key});

  static const LinearGradient brandGradient = LinearGradient(
    colors: [
      Color(0xFF7E2FA9),
      Color(0xFF7B2CBF),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomRight,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6FB),
      body: Column(
        children: [

          /// ================= CURVED HEADER =================
          SizedBox(
            height: 425,
            child: ClipPath(
              clipper: HeaderCurveClipper(),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  gradient: brandGradient,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 30,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: SafeArea(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
            
                      /// 🌙 circle silhouette
                      Positioned(
                        right: -20,
                        top: 40,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.05),
                          ),
                        ),
                      ),
            
                      /// 🕌 mosque silhouette
            Positioned.fill(
              child: Opacity(
                opacity: 0.12,
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Image.asset(
                    'assets/mosque.png',
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
            ),
            
                      /// VERSION TEXT
                      Positioned.fill(
                        child: Align(
                          alignment: const Alignment(0, 0.6),
                          child: Text(
                            "v1.0.0",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
            
                      /// HEADER CONTENT
                      Padding(
                        padding: const EdgeInsets.only(bottom: 5),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
            
                            /// TOP BAR
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Row(
                                children: const [
                                const SizedBox(width: 48),
                                  Expanded(
                                    child: Center(
                                      child: Text(
                                        "Informasi Lainnya",
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 26,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 48),
                                ],
                              ),
                            ),
            
                            const SizedBox(height: 5),
            
                            /// LOGO
                            Image.asset(
                              "assets/logo_glow.png",
                              height: 250,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          /// ================= SCROLL CONTENT =================
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(top: 14, bottom: 30),
              child: Column(
                children: const [

                  PremiumCard(
                    title: "Tentang Aplikasi",
                    text:
                        "IbadahKu membantu umat muslim menjalankan ibadah "
                        "harian secara praktis dengan tampilan modern "
                        "dan pengalaman nyaman.",
                  ),

                  PremiumCard(
                    title: "Visi & Misi",
                    text:
                        "Menciptakan aplikasi ibadah digital modern "
                        "yang membantu meningkatkan konsistensi ibadah.",
                  ),

                  PremiumCard(
                    title: "Pengembang",
                    text:
                        "Resna Rahmawati\nSMKN 1 Cianjur • RPL",
                  ),

                  PremiumCard(
                    title: "Info Aplikasi",
                    text:
                        "Framework : Flutter\nVersi : 1.0.0\n© 2026 IbadahKu",
                  ),

                  SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

//// ================= CURVE CLIPPER =================
class HeaderCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0, size.height - 40);

    path.quadraticBezierTo(
      size.width / 2,
      size.height + 10,
      size.width,
      size.height - 40,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

/// ================= PREMIUM CARD =================
class PremiumCard extends StatelessWidget {
  final String title;
  final String text;

  const PremiumCard({
    super.key,
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin:
          const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      constraints: const BoxConstraints(minHeight: 120),
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color:
                const Color(0xFF7E2FA9).withOpacity(0.06),
            blurRadius: 30,
            spreadRadius: 1,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
              color: Color(0xFF7E2FA9),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14.5,
              height: 1.65,
              color: Color(0xFF3A3A3A),
            ),
          ),
        ],
      ),
    );
  }
}