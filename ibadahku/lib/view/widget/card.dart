import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class CardHome extends StatefulWidget {
  final String img;
  final String nama;
  final Widget? page;

  const CardHome({
    super.key,
    required this.img,
    required this.nama,
    this.page,
  });

  @override
  State<CardHome> createState() => _CardHomeState();
}

class _CardHomeState extends State<CardHome>
    with SingleTickerProviderStateMixin {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7B3FE4);

    return AnimatedScale(
      duration: const Duration(milliseconds: 110),
      curve: Curves.easeOut,
      scale: _pressed ? 0.95 : 1,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),

          /// Glow muncul saat ditekan
          boxShadow: [
            BoxShadow(
              color: purple.withOpacity(_pressed ? 0.28 : 0.12),
              blurRadius: _pressed ? 22 : 12,
              spreadRadius: _pressed ? 1.2 : 0.4,
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),

            /// Ripple premium
            splashColor: purple.withOpacity(0.22),
            highlightColor: purple.withOpacity(0.10),

            onHighlightChanged: (v) {
              setState(() => _pressed = v);
            },

            onTap: () {
              if (widget.page != null) {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => widget.page!),
                );
              }
            },

            child: Ink(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),

                /// Border premium
                border: Border.all(color: purple, width: 1.4),

                /// Background berubah soft saat tekan
                color: _pressed
                    ? purple.withOpacity(0.08)
                    : Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 10,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// ICON SCALE ANIMATION
                    AnimatedScale(
                      duration: const Duration(milliseconds: 120),
                      scale: _pressed ? 0.90 : 1,
                      child: Image.asset(
                        widget.img,
                        width: 54,
                        height: 54,
                        fit: BoxFit.contain,
                      ),
                    ),

                    const Gap(6),

                    /// TEXT
                    AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 120),
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                        color: _pressed ? purple : Colors.black87,
                      ),
                      child: Text(
                        widget.nama,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}