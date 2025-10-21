import 'package:app_economia/widgets/animated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TopDecoration extends StatelessWidget {
  const TopDecoration(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.onButtonTab});

  final String title;
  final String subtitle;

  final Function onButtonTab;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(height: 20.h),
      Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(width: 8.w),
          AnimatedButton(
            width: 24.w,
            height: 24.w,
            colorDarken: true,
            widget: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 12.sp,
            ),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.h),
              color: const Color.fromRGBO(150, 14, 83, 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 0,
                  offset: const Offset(-3, 6),
                ),
              ],
            ),
            onPressed: () => onButtonTab(),
          ),
          SizedBox(width: 8.w),
          Column(children: [
            SizedBox(
              width: 100.w,
              child: RichText(
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                text: TextSpan(
                  style: TextStyle(fontSize: 8.sp),
                  children: <TextSpan>[
                    TextSpan(
                      text: title,
                      style: TextStyle(
                        fontFamily: 'inter-semibold',
                        fontSize: 11.sp,
                        color: const Color(0xFF960E53),
                      ),
                    ),
                    TextSpan(
                      text: subtitle,
                      style: TextStyle(
                        color: const Color(0xFF777777),
                        height: 1.5,
                        fontSize: 8.sp,
                        fontFamily: 'inter-regular',
                      ),
                    )
                  ],
                ),
              ),
            ),
          ]),
          const Spacer(),
          Transform.rotate(
            angle: 1.5708,
            child: Image(
              image: const AssetImage('assets/arrow.png'),
              width: 20.w,
              height: 10.h,
            ),
          ),
          SizedBox(width: 1.w),
        ],
      ),
    ]);
  }
}
