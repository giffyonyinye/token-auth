import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:token_auth/core/constants/app_colors.dart';
import 'package:token_auth/core/constants/font_styles.dart';
import 'package:token_auth/core/constants/app_strings.dart';

class NextIndicator extends StatelessWidget {
  final int currentIndex;
  final List onBoardingImagesList;

  final double width;
  final double height;
  final double widthCircular;
  final double heightCircular;
  final double strokeWidth;

  const NextIndicator({
    super.key,
    required this.currentIndex,
    required this.onBoardingImagesList,
    required this.width,
    required this.height,
    required this.widthCircular,
    required this.heightCircular,
    required this.strokeWidth,
  });

  bool _isTablet(BuildContext context) {
    final shortestSide = MediaQuery.of(context).size.shortestSide;
    return shortestSide > 600; // treat >600dp as tablet
  }

  @override
  Widget build(BuildContext context) {
    final isLastPage = currentIndex == onBoardingImagesList.length - 1;
    final isTablet = _isTablet(context);

    return Container(
      width: isLastPage ? null : width.w,
      height: isLastPage ? null : height.h,
      padding: isLastPage
          ? EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h)
          : null,
      decoration: BoxDecoration(
        shape: isLastPage ? BoxShape.rectangle : BoxShape.circle,
        color: AppColors.primary,
        borderRadius: isLastPage ? BorderRadius.circular(10.r) : null,
      ),
      child: isLastPage
          ? Text(
        AppStrings.get_started, // from your constants
        style: isTablet
            ? AppStyles.styleBold22(context: context, color: Colors.white)
            : AppStyles.style50014(context: context, color: Colors.white),
      )
          : Icon(
        Directionality.of(context) == TextDirection.ltr
            ? Icons.arrow_forward_ios
            : Icons.arrow_back_ios_sharp,
        color: Colors.white,
        size: isTablet ? 32.sp : 24.sp,
      ),
    );
  }
}
