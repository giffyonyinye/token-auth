import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:token_auth/core/constants/app_colors.dart';
import 'package:token_auth/core/constants/app_images.dart';

import '../widgets/widgets.dart';


class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        elevation: 0,
        centerTitle: true,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset(
              AppImages.amb_security_logo,
              height: 35.h, // adjust size
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          TokenTile(
            productName: "Alpha Morgan Bank Limited",
            token: "3330 6098",
            imagePath: AppImages.ambLogo,
          ),
        ],
      ),
      floatingActionButton: ExpandableFab(
        onAddIdentity: () {
          print("Add Identity tapped");
        },
        onScanQr: () {
          print("Scan QR tapped");
        },
        onSettings: () {
          print("Settings tapped");
        },
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
