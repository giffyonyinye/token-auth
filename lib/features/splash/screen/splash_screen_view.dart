import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:token_auth/core/constants/app_images.dart';

class SplashScreenMobile extends StatefulWidget {
  const SplashScreenMobile({super.key});

  @override
  State<SplashScreenMobile> createState() => _SplashScreenMobileState();
}

class _SplashScreenMobileState extends State<SplashScreenMobile> {
  late PageController _pageController;
  int _currentPage = 0;

  final List<String> images = [
    AppImages.splashImage,
    AppImages.amb_security_logo, // second image
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 0);

    // Auto swipe every 2.5 seconds
    Timer.periodic(const Duration(seconds: 2), (timer) {
      if (_currentPage < images.length - 1) {
        _currentPage++;
        _pageController.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [

        Opacity(
          opacity: 0.03,
          child: Image.asset(
            AppImages.ambLogo,
            fit: BoxFit.cover,
          ),
        ),

        // Foreground animated logos
        Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: SizedBox(
              height: 200.h,
              width: 200.w,
              child: PageView.builder(
                controller: _pageController,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: images.length,
                itemBuilder: (context, index) {
                  return Image.asset(images[index]);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}
