import 'dart:math';
import 'dart:ui';
import 'package:abc/view/letsgoscreen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import "loginscreen.dart";




class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _arcAnimation;

  @override
  void initState() {
    super.initState();

    // Animation Controller
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _arcAnimation = Tween<double>(begin: 0, end: pi).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    // Navigate to RentRider after 4 seconds
    Future.delayed(const Duration(seconds:2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) =>  RentRider()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Soft Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFB7E9F7), Color(0xFFE8EAF6), Color(0xFFFFFBF2)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          // Airy Particle Effect
          Positioned.fill(child: ParticleEffect()),
          // Centered Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated Half Circle with Subtle Glow
                AnimatedBuilder(
                  animation: _arcAnimation,
                  builder: (context, child) {
                    return CustomPaint(
                      size: const Size(200, 100),
                      painter: HalfCirclePainter(animationValue: _arcAnimation.value),
                    );
                  },
                ),
                const SizedBox(height: 20),
                // App Name with Light Gradient and Shadow
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    colors: [Colors.blue, Colors.purple],
                  ).createShader(bounds),
                  child: Text(
                    "RentRider",
                    style: GoogleFonts.quicksand(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [
                        Shadow(
                          blurRadius: 6.0,
                          color: Colors.black26,
                          offset: Offset(1, 2),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                // Loading Indicator
                const CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.blueAccent),
                  strokeWidth: 3,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class HalfCirclePainter extends CustomPainter {
  final double animationValue;

  HalfCirclePainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    final glowPaint = Paint()
      ..color = Colors.blueAccent.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6
      ..maskFilter = const MaskFilter.blur(BlurStyle.outer, 8);

    final arcPaint = Paint()
      ..color = Colors.lightBlueAccent
      ..style = PaintingStyle.fill;

    // Draw glowing outline
    canvas.drawArc(
      Rect.fromLTWH(-10, -10, size.width + 20, size.height * 2 + 20),
      pi,
      animationValue,
      true,
      glowPaint,
    );

    // Draw the animated half-circle
    canvas.drawArc(
      Rect.fromLTWH(0, 0, size.width, size.height * 2),
      pi,
      animationValue,
      true,
      arcPaint,
    );

    // Draw car icons dynamically along the arc
    const carIcons = [
      Icons.directions_car,
      Icons.local_taxi,
      Icons.car_rental,
      Icons.electric_car,
      Icons.sports_motorsports,
    ];

    const iconSize = 28.0;
    const iconColors = [
      Colors.lightBlue,
      Colors.teal,
      Colors.deepOrangeAccent,
      Colors.yellowAccent,
      Colors.pinkAccent,
    ];

    final angleStep = pi / (carIcons.length + 1);
    final radius = size.width / 2;

    for (int i = 0; i < carIcons.length; i++) {
      final angle = pi + (i + 1) * angleStep;
      final iconX = size.width / 2 + cos(angle) * radius - iconSize / 2;
      final iconY = size.height + sin(angle) * radius - iconSize / 2;

      final textPainter = TextPainter(
        text: TextSpan(
          text: String.fromCharCode(carIcons[i].codePoint),
          style: TextStyle(
            fontFamily: carIcons[i].fontFamily,
            fontSize: iconSize,
            color: iconColors[i],
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      textPainter.paint(canvas, Offset(iconX, iconY));
    }
  }

  @override
  bool shouldRepaint(HalfCirclePainter oldDelegate) {
    return oldDelegate.animationValue != animationValue;
  }
}

class ParticleEffect extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: ParticlePainter(),
    );
  }
}

class ParticlePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final random = Random();
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 30; i++) {
      final x = random.nextDouble() * size.width;
      final y = random.nextDouble() * size.height;
      final radius = random.nextDouble() * 3 + 1;

      canvas.drawCircle(Offset(x, y), radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
