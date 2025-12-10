import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:healtyca_app/home_screen.dart';
import 'package:healtyca_app/create_account_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE0F7FA), // Light cyan/greenish top
              Color(0xFFC8E6C9), // Light green bottom
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Logo Section (Common for both pages)
                Row(
                  children: [
                    Image.asset(
                      'assets/logo-health.png',
                      height: 120,
                    ),
                  ],
                ),
                
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (int page) {
                      setState(() {
                        _currentPage = page;
                      });
                    },
                    children: [
                      // Page 1
                      _buildPageContent(
                        imageAsset: 'assets/doctor.png',
                        title: 'Take Control of Your Health',
                        description: 'A smart health app that helps you monitor your daily activities and those of your family, and provides first aid when illness strikes with an AI-based health assistant.',
                      ),
                      // Page 2
                      _buildPageContent(
                        imageAsset: 'assets/doctor-cewe.png',
                        title: 'Take Control of Your Health',
                        description: 'Ready to start your healthy lifestyle journey?\nLog in and start your health journey.',
                      ),
                    ],
                  ),
                ),

                // Bottom Section (Dots and Button)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Pagination Dots
                    Row(
                      children: List.generate(2, (index) {
                        return Container(
                          margin: const EdgeInsets.only(right: 6),
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: _currentPage == index ? Colors.black87 : Colors.grey[400],
                            shape: BoxShape.circle,
                          ),
                        );
                      }),
                    ),

                    // Button
                    ElevatedButton(
                      onPressed: () {
                        if (_currentPage == 0) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const CreateAccountScreen()),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF2E7D32),
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      child: Text(
                        _currentPage == 0 ? 'Next' : 'Get Started',
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPageContent({
    required String imageAsset,
    required String title,
    required String description,
  }) {
    return Column(
      children: [
        const Spacer(flex: 1),
        // Doctor Image Section
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.4),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Image.asset(
            imageAsset,
            height: 250,
            fit: BoxFit.contain,
          ),
        ),
        const Spacer(flex: 1),

        // Title
        Text(
          title,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF2E7D32),
          ),
        ),
        const SizedBox(height: 16),

        // Description
        Text(
          description,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.grey[600],
            height: 1.5,
          ),
        ),
        const Spacer(flex: 2),
      ],
    );
  }
}
