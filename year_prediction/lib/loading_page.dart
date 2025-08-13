import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:year_prediction/animate_stars.dart';
import 'package:year_prediction/homepage.dart';
import 'theme.dart';

List<String> getRoastMessages() => [
  "Doing a simple task your stupid ahh brain couldn't ",
  "Wow, such a tough question ",
  "I had to call NASA for this one ",
  // You can add/customize more, just update this list.
];

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});
  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  late final int inputYear;
  late final List<String> roasts;
  int _current = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    inputYear = ModalRoute.of(context)?.settings.arguments as int? ?? 2025;
    roasts = (getRoastMessages().toList()..shuffle()).take(3).toList();
    _startRoastCycle();
  }

  void _startRoastCycle() async {
    for (int i = 0; i < roasts.length; i++) {
      if (!mounted) return;
      setState(() => _current = i);
      await Future.delayed(const Duration(milliseconds: 1700));
    }
    // Show result after last roast
    await Future.delayed(const Duration(milliseconds: 800));
    if (mounted) {
      Navigator.of(
        context,
      ).pushReplacementNamed('/result', arguments: inputYear);
    }
  }

  @override
  Widget build(BuildContext context) {
    final roast = roasts[_current];

    return Stack(
      children: [
        const GalaxyBackground(),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: GlassCard(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 80,
                    child: Center(
                      child: DefaultTextStyle(
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                          fontSize: 22,
                          color: neonPink,
                        ),
                        child: AnimatedTextKit(
                          key: ValueKey(roast),
                          repeatForever: false,
                          totalRepeatCount: 1,
                          animatedTexts: [
                            TypewriterAnimatedText(
                              roast,
                              speed: const Duration(milliseconds: 41),
                              cursor: "█",
                            ),
                          ],
                          isRepeatingAnimation: false,
                          displayFullTextOnTap: false,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Circular loader and progress
                  SpinKitRing(
                    color: neonBlue,
                    lineWidth: 4.6,
                    size: 46,
                  ).animate(onPlay: (ctrl) => ctrl.repeat()).fadeIn(),
                  const SizedBox(height: 22),
                  // Progress indicator of roast cycle
                  SizedBox(
                    width: 100,
                    child: LinearProgressIndicator(
                      value: (_current + 1) / roasts.length,
                      minHeight: 5,
                      backgroundColor: Colors.white10,
                      valueColor: AlwaysStoppedAnimation<Color>(neonPink),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // Fixed: Wrap AnimatedStars with IgnorePointer to allow touch events to pass through
        const IgnorePointer(child: AnimatedStars()),
      ],
    );
  }
}
