import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class AiMenuCard extends StatefulWidget {
  final String img;
  final String title;
  final Widget? page;

  const AiMenuCard({
    super.key,
    required this.img,
    required this.title,
    this.page,
  });

  @override
  State<AiMenuCard> createState() => _AiMenuCardState();
}

class _AiMenuCardState extends State<AiMenuCard>
    with SingleTickerProviderStateMixin {
  bool _pressed = false;
  late AnimationController _glowCtrl;

  @override
  void initState() {
    super.initState();
    _glowCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glowCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const purple = Color(0xFF7B3FE4);

    return AnimatedBuilder(
      animation: _glowCtrl,
      builder: (context, _) {
        final glow = 0.12 + (_glowCtrl.value * 0.25);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 120),
          transform: Matrix4.translationValues(_pressed ? 4 : 0, 0, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: purple.withOpacity(glow),
                blurRadius: 22,
                spreadRadius: 1.1,
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            child: InkWell(
              borderRadius: BorderRadius.circular(18),
              splashColor: purple.withOpacity(0.25),
              highlightColor: purple.withOpacity(0.10),
              onHighlightChanged: (v) => setState(() => _pressed = v),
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
                  border: Border.all(color: purple, width: 1.4),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: _pressed
                        ? [
                            purple.withOpacity(0.15),
                            purple.withOpacity(0.08),
                          ]
                        : [
                            Colors.white,
                            const Color(0xFFF7F3FF),
                          ],
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 10,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedScale(
                        duration: const Duration(milliseconds: 120),
                        scale: _pressed ? 0.92 : 1,
                        child: Image.asset(
                          widget.img,
                          width: 56,
                          height: 56,
                          fit: BoxFit.contain,
                        ),
                      ),
                      const Gap(6),
                      Text(
                        widget.title,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: purple,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}