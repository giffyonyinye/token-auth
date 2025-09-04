import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:token_auth/core/constants/app_colors.dart';
import 'package:token_auth/core/constants/font_styles.dart';
import 'package:token_auth/features/MainPage/screens/main_page.dart';
import 'package:token_auth/features/on_boarding/components/skip_button.dart';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/router/router.dart';
import 'next_indicator.dart';

class OnBoardingViewMobile extends StatefulWidget {
  const OnBoardingViewMobile({
    super.key,
    this.controller,
    required this.onBoardingImagesList,
    required this.currentIndex,
    required this.onBoardingLabelList,
  });

  final PageController? controller;
  final List<String> onBoardingImagesList;
  final List<String> onBoardingLabelList;
  final int currentIndex;

  @override
  State<OnBoardingViewMobile> createState() => _OnBoardingViewMobileState();
}

class _OnBoardingViewMobileState extends State<OnBoardingViewMobile> {
  late int currentIndex;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.currentIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      textDirection: TextDirection.ltr, // always LTR now
      children: [
        PageView.builder(
          controller: widget.controller,
          itemCount: widget.onBoardingImagesList.length,
          physics: const NeverScrollableScrollPhysics(),
          onPageChanged: (value) => setState(() => currentIndex = value),
          itemBuilder: (context, index) => Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Gap(100.h),
              Image.asset(
                widget.onBoardingImagesList[index],
                height: 0.43.sh,
                fit: BoxFit.cover,
              ),
              Gap(20.h),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 0.15.sw,
                  vertical: 0.02.sh,
                ),
                child: Text(
                  widget.onBoardingLabelList[index],
                  textAlign: TextAlign.center,
                  style: AppStyles.style40016(
                    context: context,
                    color: AppColors.greyTextColor,
                  ),
                ),
              ),
              Gap(32.h),
              SmoothPageIndicator(
                controller: widget.controller!,
                count: widget.onBoardingImagesList.length,
                axisDirection: Axis.horizontal,
                effect: const JumpingDotEffect(
                  dotWidth: 12.0,
                  dotHeight: 12.0,
                  paintStyle: PaintingStyle.stroke,
                  strokeWidth: 1.5,
                  activeDotColor: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SkipButton(),
        Positioned(
          bottom: 0.02.sh,
          left: 0, // always LTR now
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: GestureDetector(
              onTap: () async {
                if (currentIndex == widget.onBoardingImagesList.length - 1) {
                  print("Time to login");
                   GlobalRouter.navigateAndPopAll(const MainPage());
                } else {
                  setState(() {
                    currentIndex++;
                    widget.controller!.animateToPage(
                      currentIndex,
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.decelerate,
                    );
                  });
                }
              },
              child: Center(
                child: NextIndicator(
                  currentIndex: currentIndex,
                  onBoardingImagesList: widget.onBoardingImagesList,
                  width: 44.w,
                  height: 44.w,
                  widthCircular: 52.w,
                  heightCircular: 52.w,
                  strokeWidth: 1.5,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
