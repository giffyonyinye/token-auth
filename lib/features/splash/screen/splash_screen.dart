import 'dart:async';
import 'package:flutter/material.dart';
import 'package:token_auth/features/splash/screen/splash_screen_view.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/router.dart';
import '../../on_boarding/screens/on_boarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(
      const Duration(seconds: 5),
          () => GlobalRouter.navigateToFadeAnimation(const OnBoardingView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: const SplashScreenMobile(),
    );
  }
}
