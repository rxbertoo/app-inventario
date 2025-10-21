import 'package:app_economia/providers/inventory_provider.dart';
import 'package:app_economia/providers/login_provider.dart';
import 'package:app_economia/screens/home/item/widget/qr_camera_design.dart';
import 'package:app_economia/widgets/bottom_decoration.dart';
import 'package:app_economia/widgets/top_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ItemInventoryCaptureQrScreen extends StatefulWidget {
  const ItemInventoryCaptureQrScreen({super.key});

  @override
  State<ItemInventoryCaptureQrScreen> createState() =>
      _ItemInventoryCaptureQrScreenState();
}

class _ItemInventoryCaptureQrScreenState
    extends State<ItemInventoryCaptureQrScreen> {
  void _navigateBack() {
    Navigator.pop(context);
  }

  void _onQRScanned(dynamic text, dynamic controller) {
    InventoryProvider inventoryProvider = context.read<InventoryProvider>();
    LoginProvider loginProvider = context.read<LoginProvider>();

    inventoryProvider.captureItemQR(
        context, text, loginProvider.user!.userId, controller);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: const Color(0xFFF8F8F8),
        scrolledUnderElevation: 0,
      ),
      body: Column(
        children: [
          TopDecoration(
            title: "Comenzar a\nEscanear",
            subtitle: "\nLos bienes disponibles",
            onButtonTab: _navigateBack,
          ),
          SizedBox(height: 7.h),
          Expanded(
            flex: 4,
            child: QrCameraDesign(onQRScanned: (text, controller) {
              _onQRScanned(text, controller);
            }),
          ),
          const BottomDecoration(),
        ],
      ),
    );
  }
}
