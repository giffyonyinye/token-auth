import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../core/constants/app_colors.dart';

class ExpandableFab extends StatefulWidget {
  final VoidCallback onAddIdentity;
  final VoidCallback onScanQr;
  final VoidCallback onSettings;

  const ExpandableFab({
    super.key,
    required this.onAddIdentity,
    required this.onScanQr,
    required this.onSettings,
  });

  @override
  State<ExpandableFab> createState() => _ExpandableFabState();
}

class _ExpandableFabState extends State<ExpandableFab>
    with SingleTickerProviderStateMixin {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (_expanded) ...[
          _buildAction(Icons.person_add, "Add Identity", widget.onAddIdentity),
           SizedBox(height: 12.h),
          _buildAction(Icons.qr_code_scanner, "Scan QR", widget.onScanQr),
           SizedBox(height: 12.h),
          _buildAction(Icons.settings, "Settings", widget.onSettings),
           SizedBox(height: 16.h),
        ],
        FloatingActionButton(
          onPressed: () => setState(() => _expanded = !_expanded),
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40.r), // rectangular edges
          ),

          child: Icon(_expanded ? Icons.close : Icons.add, color: AppColors.bg,),
        ),
      ],
    );
  }

  Widget _buildAction(IconData icon, String label, VoidCallback onPressed) {
    return GestureDetector(
      onTap: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(2, 2),
                ),
              ],
            ),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Icon(icon, color: AppColors.primary),
                SizedBox(width: 8.w),
                Text(label, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}




class CircularImageWithLoader extends StatelessWidget {
  final String imagePath;
  final double size;
  final double strokeWidth;
  final Color color;
  final double progress; // between 0.0 and 1.0

  const CircularImageWithLoader({
    super.key,
    required this.imagePath,
    this.size = 80,
    this.strokeWidth = 6,
    this.color = Colors.blue,
    this.progress = 0.75,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Progress indicator around
          SizedBox(
            width: size,
            height: size,
            child: CircularProgressIndicator(
              value: progress, // null for infinite spinner
              strokeWidth: strokeWidth,
              color: color,
              backgroundColor: AppColors.bg,
            ),
          ),
          // Circular image in center
          ClipOval(
            child: Image.asset(
              imagePath,
              width: size - strokeWidth * 2,
              height: size - strokeWidth * 2,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}




class TokenTile extends StatelessWidget {
  final String productName;
  final String token;
  final String imagePath;

  const TokenTile({
    super.key,
    required this.productName,
    required this.token,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(
        width: 32.w,
        height: 32.h,
        child: CircularImageWithLoader(
          imagePath: imagePath,
          size: 100,
          strokeWidth: 6,
          progress: 0.6,
          color: AppColors.primary,
        ),
      ),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            productName,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 14.sp,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            token,
            style: TextStyle(
              fontSize: 26.sp,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
      trailing: IconButton(
        icon: const Icon(Icons.copy, color: AppColors.greyColor),
        onPressed: () {
          Clipboard.setData(ClipboardData(text: token));

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                "Copied",
                style: TextStyle(color: AppColors.greyColor),
                textAlign: TextAlign.center,
              ),
              backgroundColor: Colors.white,
              behavior: SnackBarBehavior.floating,
              margin: EdgeInsets.symmetric(horizontal: 150.w, vertical: 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              duration: const Duration(seconds: 1), // short duration
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
              elevation: 0,
            ),





          );
        },
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 12.w),
      isThreeLine: false,
    );
  }
}
