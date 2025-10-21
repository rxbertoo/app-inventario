import 'dart:async';

import 'package:app_economia/providers/login_provider.dart';
import 'package:app_economia/widgets/animated_button.dart';
import 'package:app_economia/widgets/bottom_decoration.dart';
import 'package:app_economia/widgets/wave_clipper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _isVisible = false;

  /*
  * This function is used to push conitnue button.
  */
  void _loginUser() {
    LoginProvider loginProvider =
        Provider.of<LoginProvider>(context, listen: false);

    if (loginProvider.user == null) {
      if (_isVisible == true) return;
      setState(() {
        _isVisible = true;
      });

      Timer(const Duration(seconds: 3), () {
        setState(() {
          _isVisible = false;
        });
      });
      return;
    }
    Navigator.pushNamed(context, "/home");
  }

  void _navigateToSearchWorker() async {
    Navigator.pushNamed(context, "/search_worker");
  }

  Widget _buildTop() {
    return Stack(
      children: [
        ClipPath(
          clipper: WaveClipper(),
          child: SizedBox(
            width: double.infinity,
            height: 85.h,
            child: Image.asset(
              'assets/font.jpg',
              fit: BoxFit.fill,
            ),
          ),
        ),
        ClipPath(
          clipper: WaveClipper(),
          child: Container(
            width: double.infinity,
            height: 85.h,
            color: const Color(0xFF960E53).withOpacity(0.8),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(top: 25.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image(
                    image: const AssetImage("assets/logo-economia.png"),
                    color: Colors.white,
                    width: 80.w,
                    height: 35.h,
                  ),
                  SizedBox(
                    height: 30.h,
                    child: VerticalDivider(
                      color: Colors.white,
                      thickness: 1.5,
                      width: 15.w,
                      endIndent: 1,
                      indent: 1,
                    ),
                  ),
                  Text(
                    "Sistema De\nInventario",
                    style: TextStyle(
                      fontFamily: 'inter-semibold',
                      color: Colors.white,
                      fontSize: 11.sp,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInfo() {
    return SizedBox(
      height: 14.h,
      child: !_isVisible
          ? Row(mainAxisAlignment: MainAxisAlignment.start, children: [
              SizedBox(width: 10.w),
              Text(
                'Seleccione un trabajador:',
                textAlign: TextAlign.left,
                style: TextStyle(
                  color: const Color(0xFF777777),
                  fontSize: 8.sp,
                  fontFamily: 'inter-regular',
                ),
              ),
            ])
          : Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(width: 10.w),
                Icon(
                  Icons.info_outline_rounded,
                  color: const Color(0xFF960E53),
                  size: 10.sp,
                ),
                SizedBox(width: 3.w),
                Text(
                  'Por favor, selecciona un trabajador',
                  style: TextStyle(
                    color: const Color(0xFF960E53),
                    fontSize: 8.sp,
                    fontFamily: 'inter-regular',
                  ),
                )
              ],
            ),
    );
  }

  Widget _buildSearchButton() {
    LoginProvider loginProvider = Provider.of<LoginProvider>(context);

    return Column(
      children: [
        _buildInfo(),
        SizedBox(height: 5.h),
        Container(
          height: 22.w,
          width: 145.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6.h),
            border: _isVisible
                ? Border.all(color: const Color(0xFF960E53), width: 2)
                : Border.all(color: Colors.white, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 0,
                offset: const Offset(-3, 6),
              ),
            ],
          ),
          child: InkWell(
            onTap: _navigateToSearchWorker,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(width: 7.w),
                  Icon(
                    Icons.search,
                    color: Colors.black,
                    size: 10.w,
                  ),
                  SizedBox(width: 6.w),
                  SizedBox(
                    width: 115.w,
                    child: Text(
                      loginProvider.user == null
                          ? 'Buscar trabajador...'
                          : loginProvider.user!.name,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFF777777),
                        fontSize: 8.sp,
                        fontFamily: 'inter-regular',
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      resizeToAvoidBottomInset: false,
      appBar: null,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTop(),
          SizedBox(height: 10.h),
          Row(
            children: [
              SizedBox(width: 10.w),
              RichText(
                text: TextSpan(
                  style: TextStyle(
                      fontSize: 8.sp, color: Colors.blue, height: 1.8),
                  children: const <TextSpan>[
                    TextSpan(
                      text: 'Para continuar con el\ninventario',
                      style: TextStyle(
                        color: Color(0xFF960E53),
                        fontFamily: 'inter-semibold',
                      ),
                    ),
                    TextSpan(
                      text: ', selecciona alguna\nde las opciones disponibles.',
                      style: TextStyle(
                        color: Color(0xFF777777),
                        fontFamily: 'inter-regular',
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 15.h),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSearchButton(),
                SizedBox(height: 20.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AnimatedButton(
                      onPressed: _loginUser,
                      width: 133.w,
                      height: 24.w,
                      colorDarken: true,
                      widget: Text(
                        'Continuar',
                        style: TextStyle(
                          fontFamily: 'inter-semibold',
                          color: Colors.white,
                          fontSize: 8.sp,
                        ),
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF960E53),
                        borderRadius: BorderRadius.circular(6.h),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 0,
                            offset: const Offset(-3, 6),
                          ),
                        ],
                      ),
                    ),
                    Transform.rotate(
                      angle: 1.5708,
                      child: Image(
                        image: const AssetImage('assets/arrow.png'),
                        width: 20.w,
                        height: 10.h,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const Spacer(),
          const BottomDecoration(),
        ],
      ),
    );
  }
}
