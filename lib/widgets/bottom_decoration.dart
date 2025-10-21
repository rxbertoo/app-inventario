import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BottomDecoration extends StatelessWidget {
  const BottomDecoration({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 15.h,
      color: const Color(0xFF410123),
      child: Center(
        child: Image(
          image: const AssetImage('assets/arrow-largos.png'),
          width: 80.w,
          height: 50.h,
          color: const Color(0xFF7A4E65),
        ),
      ),
    );
  }
}
