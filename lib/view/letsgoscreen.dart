import 'package:abc/view/navo_bar.dart';
import 'package:abc/view/rideApp.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Letsgoscreen extends StatefulWidget {
  const Letsgoscreen({super.key, required String email});

  @override
  State createState() => _LetsgoscreenState();
}

class _LetsgoscreenState extends State<Letsgoscreen>
    with TickerProviderStateMixin {
  late AnimationController _carController;
  late Animation<double> _carAnimation;

  @override
  void initState() {
    super.initState();
    _carController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
    _carAnimation = Tween<double>(begin: -100, end: 200).animate(
      CurvedAnimation(parent: _carController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _carController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background
          Container(
            decoration: const BoxDecoration(color: Colors.white),
          ),
          // Heading and Subtitle
          Padding(
            padding: const EdgeInsets.only(top: 65, left: 20, right: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Freedom on Wheels - Anytime, Anywhere!",
                  style: GoogleFonts.quicksand(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    foreground: Paint()
                      ..shader = const LinearGradient(
                        colors: [
                          Color.fromARGB(255, 14, 1, 1),
                          Color.fromARGB(255, 243, 36, 36)
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ).createShader(const Rect.fromLTWH(0, 0, 200, 50)),
                    shadows: const [
                      Shadow(
                        blurRadius: 4.0,
                        color: Colors.black26,
                        offset: Offset(2, 2),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  "Find vehicles in easy steps!",
                  style: GoogleFonts.quicksand(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                    shadows: const [
                      Shadow(
                        blurRadius: 2.0,
                        color: Colors.black26,
                        offset: Offset(1, 1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Moving Car Animation
          AnimatedBuilder(
            animation: _carAnimation,
            builder: (context, child) {
              return Positioned(
                bottom: 120,
                left: _carAnimation.value,
                child: child!,
              );
            },
            child: Image.asset(
              'assets/images/carletsgo.png',
              fit: BoxFit.cover,
            ),
          ),
          // Button
          Positioned(
            bottom: 100,
            left: 40,
            right: 40,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => NavbarScreen()));
                // Add your navigation or functionality here
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 15),
                decoration: BoxDecoration(
                  color: Colors.blue,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(2, 2),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: const Text(
                  "Let's Go",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
