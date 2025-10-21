import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:status_alert/status_alert.dart';

class AlertBanner {
  static void showAlert(
      BuildContext context, String title, String subtitle, IconData icon) {
    StatusAlert.show(
      context,
      duration: const Duration(seconds: 2),
      title: title,
      subtitle: subtitle,
      borderRadius: BorderRadius.circular(8.h),
      backgroundColor: const Color(0xFF960E53),
      titleOptions: StatusAlertTextConfiguration(
        style: TextStyle(
          fontSize: 8.sp,
          color: Colors.white,
          fontFamily: 'inter-semibold',
        ),
      ),
      subtitleOptions: StatusAlertTextConfiguration(
        style: TextStyle(
          fontSize: 7.sp,
          color: Colors.white,
          fontFamily: 'inter-regular',
        ),
      ),
      configuration: IconConfiguration(
        icon: icon,
        color: Colors.white,
      ),
      maxWidth: 120.w,
    );
  }
}
