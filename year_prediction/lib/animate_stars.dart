// ignore_for_file: deprecated_member_use

import 'dart:math';
import 'package:flutter/material.dart';

class AnimatedStars extends StatefulWidget {
  const AnimatedStars({super.key});
  @override
  State<AnimatedStars> createState() => _AnimatedStarsState();
}

class _AnimatedStarsState extends State<AnimatedStars>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  static const int starCount = 60;
  late List<Offset> starPositions;
  late List<double> starSpeeds;
  final Random rand = Random();

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 16),
    )..repeat();
    starPositions = List.generate(
      starCount,
      (_) => Offset(rand.nextDouble(), rand.nextDouble()),
    );
    starSpeeds = List.generate(
      starCount,
      (_) => rand.nextDouble() * 0.0005 + 0.0002,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Alternative approach: wrap the CustomPaint itself with IgnorePointer
    return IgnorePointer(
      child: CustomPaint(
        painter: StarFieldPainter(_controller, starPositions, starSpeeds),
        size: MediaQuery.of(context).size,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class StarFieldPainter extends CustomPainter {
  final Animation<double> animation;
  final List<Offset> positions;
  final List<double> speeds;

  StarFieldPainter(this.animation, this.positions, this.speeds)
    : super(repaint: animation);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint starPaint = Paint()..color = Colors.white.withOpacity(0.77);
    for (int i = 0; i < positions.length; i++) {
      Offset norm = positions[i];
      final pos = Offset(norm.dx * size.width, norm.dy * size.height);
      final double t = animation.value;
      // Twinkle
      final double scale = 1 + 0.14 * sin((norm.dx + norm.dy) * 30 + t * 10);
      final double radius = 1.2 + 1 * scale;
      canvas.drawCircle(
        pos,
        radius,
        starPaint..maskFilter = MaskFilter.blur(BlurStyle.normal, 2.1),
      );
      // Animate downward drift
      norm = Offset(norm.dx, (norm.dy + speeds[i]) % 1.0);
      positions[i] = norm;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
