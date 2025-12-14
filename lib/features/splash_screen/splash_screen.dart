import 'dart:async';
import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import '../../core/resources/assets_images.dart';
import '../../core/resources/colors_manager.dart';
import '../onboarding/onboarding_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.primaryColor,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          Center(
            child: FadeInDownBig(
              duration: Duration(seconds: 2),
              child: Image.asset(ImageAssets.appLogo),
            ),
          ),

          Spacer(),
          FadeInUpBig(
            onFinish: (direction) {
              Navigator.pushReplacement(
                context,
                PageRouteBuilder(
                  transitionDuration: Duration(seconds: 1),
                  pageBuilder: (context, animation, secondaryAnimation) {
                    return OnboardingScreen();
                  },
                ),
              );
            },
            delay: Duration(seconds: 2),
            child: Image.asset(ImageAssets.route),
          ),
        ],
      ),
    );
  }
}
