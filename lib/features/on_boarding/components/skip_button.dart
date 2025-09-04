import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:token_auth/core/constants/app_colors.dart';
import 'package:token_auth/core/constants/font_styles.dart';
import 'package:token_auth/core/constants/app_strings.dart';
import 'package:token_auth/features/MainPage/screens/main_page.dart';

import '../../../core/router/router.dart';

class SkipButton extends StatelessWidget {
  const SkipButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned.directional(
      end: 12.w,
      top: 12.h,
      textDirection: Directionality.of(context),
      child: TextButton(
        onPressed: () async {
          print("Time to login");
           GlobalRouter.navigateAndPopAll(const MainPage());
        },
        style: TextButton.styleFrom(
          foregroundColor: Colors.black,
        ),
        child: Text(
          AppStrings.skip, // use your constants
          style: AppStyles.style40016(
            context: context,
            color: AppColors.secondaryColor,
          ),
        ),
      ),
    );
  }
}
