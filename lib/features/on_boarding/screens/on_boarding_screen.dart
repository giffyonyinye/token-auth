import 'package:flutter/material.dart';
import 'package:token_auth/core/constants/app_images.dart';
import '../../../core/constants/app_strings.dart';
import '../components/on_boarding_view.dart';

class OnBoardingView extends StatefulWidget {
  const OnBoardingView({super.key});

  @override
  State<OnBoardingView> createState() => _OnBoardingViewState();
}

class _OnBoardingViewState extends State<OnBoardingView> {
  int currentIndex = 0;
  late PageController _pageController;

  final onBoardingImagesList = [
    AppImages.onBoarding1,
    AppImages.onBoarding2,
    AppImages.onBoarding3

  ];

  final onBoardingLabelList = [
    AppStrings.onboarding1,
    AppStrings.onboarding2,
    AppStrings.onboarding3,
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: OnBoardingViewMobile(
          currentIndex: currentIndex,
          controller: _pageController,
          onBoardingImagesList: onBoardingImagesList,
          onBoardingLabelList: onBoardingLabelList,
        ),
      ),
    );
  }
}
