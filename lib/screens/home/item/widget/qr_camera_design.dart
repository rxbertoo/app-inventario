import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class QrCameraDesign extends StatefulWidget {
  const QrCameraDesign({super.key, required this.onQRScanned});

  final Function onQRScanned;

  @override
  State<QrCameraDesign> createState() => _QrCameraDesignState();
}

class _QrCameraDesignState extends State<QrCameraDesign> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  bool _isFlash = false;
  QRViewController? controller;

  @override
  void initState() {
    super.initState();
  }

  @override
  void reassemble() {
    super.reassemble();
    if (controller != null) {
      if (Platform.isIOS) {
        controller!.resumeCamera();
      } else if (Platform.isAndroid) {
        controller!.pauseCamera();
      }
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  void _toggleFlash() {
    if (controller != null) {
      controller?.toggleFlash();
      setState(() {
        _isFlash = !_isFlash;
      });
    }
  }

  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      this.controller = controller;
    });

    controller.scannedDataStream.listen((result) {
      String text = result.code.toString();

      if (text.isEmpty || text.length > 40) return;
      controller.pauseCamera();
      widget.onQRScanned(text, controller);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        QRView(
          key: qrKey,
          onQRViewCreated: _onQRViewCreated,
          overlay: QrScannerOverlayShape(
            borderColor: Colors.white,
            overlayColor: const Color(0xFFB8B8B8).withOpacity(0.8),
            borderLength: 22.h,
            borderWidth: 10,
            borderRadius: 5.sp,
            cutOutSize: 80.h,
            cutOutBottomOffset: 55,
          ),
        ),
        Center(
          child: Padding(
            padding: EdgeInsets.only(top: 90.h),
            child: Text(
              'Por favor alinea el codigo QR en el\n cuadro de arriba para escanearlo.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black45,
                fontFamily: "inter-regular",
                fontSize: 8.sp,
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 16.0,
          right: 16.0,
          child: InkWell(
            onTap: _toggleFlash,
            child: Container(
              height: 25.w,
              width: 25.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4.h),
                color: const Color(0xFF960E53),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 0,
                    offset: const Offset(-3, 6),
                  ),
                ],
              ),
              child: Icon(
                _isFlash ? Icons.flashlight_on : Icons.flashlight_off,
                color: Colors.white,
                size: 10.sp,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
