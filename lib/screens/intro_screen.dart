import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'home_screen.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Using a Container to apply the gradient across the whole screen
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blueGrey[900]!, 
              Colors.black,
            ],
          ),
        ),
        child: Stack(
          children: [
            // Abstract background flare for depth
            Positioned(
              top: -50,
              left: -50,
              child: CircleAvatar(
                radius: 100,
                backgroundColor: Colors.white.withOpacity(0.03),
              ),
            ),
            Positioned(
              top: 50,
              right: 20,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.white.withOpacity(0.03),
              ),
            ),           
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Spacer(flex: 2),
                    
                    // Main Animation - using a fallback in case of path issues
                    Center(
                      child: Lottie.asset(
                        'assets/lottie/sunny.json',
                        width: 300,
                        errorBuilder: (context, error, stackTrace) => 
                            const Icon(Icons.wb_sunny_rounded, size: 100, color: Colors.orangeAccent),
                      ),
                    ),
                    
                    const Spacer(),

                    const Text(
                      'Dewpoint',
                      style: TextStyle(
                        fontSize: 44,
                        color: Colors.white,
                        fontWeight: FontWeight.w200,
                        letterSpacing: 1.5,
                      ),
                    ),
                    
                    const SizedBox(height: 12),
                    
                    Text(
                      'Atmospheric precision\nin the palm of your hand.',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white.withOpacity(0.5),
                        height: 1.4,
                      ),
                    ),
                    
                    const Spacer(),

                    // Action Button
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const HomeScreen()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 22),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Get Started',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.arrow_forward_ios_rounded, color: Colors.black, size: 16),
                          ],
                        ),
                      ),
                    ),
                    
                    const SizedBox(height: 60),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}