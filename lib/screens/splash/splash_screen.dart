import 'dart:async';

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:pharmacy/config/routes/app_routes.dart';
import 'package:pharmacy/config/services/navigator_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 4), () {
      nav().pushNamedAndRemoveUntil(Routes.authWelcomeScreen);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Center Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Animated Logo
                FadeInDown(
                  duration: const Duration(milliseconds: 1200),
                  child: Container(
                    height: 180,
                    width: 180,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/icons/app_logo.png'),
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                // const SizedBox(height: 30),
                // // Tagline
                // FadeInUp(
                //   delay: const Duration(milliseconds: 1000),
                //   duration: const Duration(milliseconds: 800),
                //   child: Text(
                //     'Your Health, Our Priority',
                //     style: GoogleFonts.poppins(
                //       fontSize: 16,
                //       color: Colors.grey[600],
                //       letterSpacing: 0.5,
                //     ),
                //   ),
                // ),
              ],
            ),
          ),
          // Bottom Footer
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: FadeIn(
              delay: const Duration(milliseconds: 1500),
              child: const Center(
                child: Padding(
                  padding: EdgeInsets.only(bottom: 20),
                  child: CircularProgressIndicator(
                    color: Color(0xFF009688),
                    strokeWidth: 2,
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
