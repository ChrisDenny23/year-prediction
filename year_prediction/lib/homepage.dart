// home_page.dart
// ignore_for_file: deprecated_member_use, avoid_print

import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:year_prediction/animate_stars.dart';
import 'theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _yearController = TextEditingController();

  // For subtle focus and glow
  bool _textFieldFocused = false;
  bool _buttonHovered = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const GalaxyBackground(),
        Scaffold(
          backgroundColor: Colors.transparent,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: GlassCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 28,
                  vertical: 38,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Animate(
                      effects: [
                        FadeEffect(),
                        SlideEffect(begin: Offset(0, -0.12)),
                      ],
                      child: Text(
                        'Year Predictor',
                        style: Theme.of(context).textTheme.headlineLarge
                            ?.copyWith(
                              shadows: [
                                Shadow(
                                  color: neonBlue.withOpacity(0.5),
                                  blurRadius: 16.0,
                                ),
                              ],
                            ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Enter a year and watch the galaxy predict the next one for you.",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge,
                    ).animate().fade().slideY(
                      begin: 0.2,
                      duration: 800.ms,
                      delay: 500.ms,
                    ),
                    const SizedBox(height: 28),
                    Form(
                      key: _formKey,
                      child: Focus(
                        onFocusChange: (focused) {
                          // Debug line
                          setState(() => _textFieldFocused = focused);
                        },
                        child: AnimatedContainer(
                          duration: 250.ms,
                          decoration: BoxDecoration(
                            boxShadow: _textFieldFocused
                                ? [
                                    BoxShadow(
                                      color: neonPink.withOpacity(0.15),
                                      blurRadius: 24,
                                      spreadRadius: 5,
                                    ),
                                  ]
                                : [],
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: TextFormField(
                            controller: _yearController,
                            style: GoogleFonts.montserrat(
                              fontSize: 24,
                              color: neonBlue,
                              fontWeight: FontWeight.w700,
                            ),
                            keyboardType: TextInputType.number,
                            textAlign: TextAlign.center,
                            enabled: true,
                            readOnly: false,
                            autofocus: false,
                            decoration: InputDecoration(
                              labelText: "Year",
                              hintText: "e.g. 2025",
                              floatingLabelBehavior:
                                  FloatingLabelBehavior.always,
                              prefixIcon: Icon(
                                Icons.calendar_month_rounded,
                                color: neonPink,
                              ),
                            ),
                            validator: (value) {
                              if (value == null ||
                                  value.isEmpty ||
                                  int.tryParse(value) == null) {
                                return 'Please enter a valid year';
                              }
                              return null;
                            },
                            onChanged: (value) =>
                                print('Typed: $value'), // Debug line
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 36),
                    MouseRegion(
                      onEnter: (_) => setState(() => _buttonHovered = true),
                      onExit: (_) => setState(() => _buttonHovered = false),
                      child: Animate(
                        effects: [ScaleEffect(duration: 250.ms)],
                        child: ElevatedButton(
                          style: ButtonStyle(
                            backgroundColor:
                                WidgetStateProperty.resolveWith<Color>((
                                  states,
                                ) {
                                  if (states.contains(WidgetState.hovered) ||
                                      _buttonHovered) {
                                    return neonBlue;
                                  }
                                  return neonPink;
                                }),
                            shadowColor: WidgetStateProperty.all(
                              neonPink.withAlpha(60),
                            ),
                          ),
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              FocusManager.instance.primaryFocus?.unfocus();
                              Navigator.of(context).pushNamed(
                                '/loading',
                                arguments: int.parse(_yearController.text),
                              );
                            }
                          },
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.rocket_launch_rounded, size: 22),
                              const SizedBox(width: 10),
                              Text("Predict"),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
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

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const GlassCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: cardGlassGradient,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(width: 1.9, color: Colors.white.withOpacity(0.21)),
        boxShadow: [
          BoxShadow(
            color: neonPurple.withOpacity(0.08),
            blurRadius: 18,
            spreadRadius: 6,
          ),
        ],
      ),
      child: child,
    );
  }
}

class GalaxyBackground extends StatelessWidget {
  final bool blur;
  const GalaxyBackground({super.key, this.blur = true});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background image/gradient
          Container(
            decoration: const BoxDecoration(gradient: mainGalaxyGradient),
          ),
          // Galaxy image asset
          Image.asset(
            'assets/galaxy-bg.jpg',
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.57),
            colorBlendMode: BlendMode.darken,
          ),
          if (blur)
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(color: Colors.transparent),
            ),
        ],
      ),
    );
  }
}
