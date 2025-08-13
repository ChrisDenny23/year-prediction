// result_page.dart
// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:year_prediction/animate_stars.dart';
import 'package:year_prediction/homepage.dart';
import 'theme.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key});
  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> with TickerProviderStateMixin {
  late final int inputYear;
  late AnimationController _controller;
  late Animation<double> _scaleAnim;

  bool _buttonHovered = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    inputYear = (ModalRoute.of(context)?.settings.arguments as int?) ?? 2025;
    _controller = AnimationController(vsync: this, duration: 900.ms);
    _scaleAnim = CurvedAnimation(parent: _controller, curve: Curves.elasticOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get _resultText => (inputYear + 1).toString();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const GalaxyBackground(),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: GlassCard(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 38),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "NEXT YEAR IS:",
                    style: Theme.of(
                      context,
                    ).textTheme.labelLarge!.copyWith(letterSpacing: 2.8),
                  ).animate().fadeIn(delay: 100.ms),
                  const SizedBox(height: 22),
                  ScaleTransition(
                    scale: _scaleAnim,
                    child: Animate(
                      effects: [
                        FadeEffect(duration: 700.ms),
                        SlideEffect(duration: 400.ms, begin: Offset(0, 0.25)),
                      ],
                      child: Text(
                        _resultText,
                        style: TextStyle(
                          fontSize: 80,
                          fontWeight: FontWeight.bold,
                          foreground: Paint()
                            ..shader = LinearGradient(
                              colors: [neonPink, neonBlue],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ).createShader(const Rect.fromLTWH(0, 0, 200, 100)),
                          letterSpacing: 5.0,
                          shadows: const [
                            Shadow(
                              blurRadius: 32,
                              color: neonBlue,
                              offset: Offset(0, 0),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 26),
                  Animate(
                    effects: [
                      FadeEffect(duration: 800.ms),
                      SlideEffect(begin: Offset(0, 0.35)),
                    ],
                    delay: 720.ms,
                    child: Text(
                      "Galactic predictions, just for you. Want to try again?",
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 40),
                  MouseRegion(
                    onEnter: (_) => setState(() => _buttonHovered = true),
                    onExit: (_) => setState(() => _buttonHovered = false),
                    child:
                        GestureDetector(
                              onTap: () {
                                Navigator.of(
                                  context,
                                ).pushNamedAndRemoveUntil('/', (_) => false);
                              },
                              child: AnimatedContainer(
                                duration: 220.ms,
                                curve: Curves.easeOut,
                                decoration: BoxDecoration(
                                  boxShadow: _buttonHovered
                                      ? [
                                          BoxShadow(
                                            color: neonBlue.withOpacity(0.24),
                                            blurRadius: 28,
                                            spreadRadius: 3,
                                          ),
                                        ]
                                      : [],
                                  borderRadius: BorderRadius.circular(15),
                                  gradient: LinearGradient(
                                    colors: _buttonHovered
                                        ? [neonBlue, neonPink]
                                        : [neonPink, neonBlue],
                                  ),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 16,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.refresh_rounded,
                                      color: Colors.white.withOpacity(0.98),
                                      size: 23,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
                                      "Try Again",
                                      style: TextStyle(
                                        fontFamily: 'Orbitron',
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 20,
                                        letterSpacing: 1.6,
                                        shadows: [
                                          Shadow(
                                            color: neonPink.withOpacity(0.11),
                                            blurRadius: 7,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                            .animate()
                            .fadeIn(delay: 1200.ms)
                            .scaleXY(begin: 0.95, end: 1.00, duration: 300.ms),
                  ),
                ],
              ),
            ),
          ),
        ),
        const AnimatedStars(),
      ],
    );
  }
}
