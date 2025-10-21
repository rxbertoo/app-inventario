import 'package:app_economia/components/string_utils.dart';
import 'package:app_economia/models/inventory.dart';
import 'package:app_economia/widgets/bottom_decoration.dart';
import 'package:app_economia/widgets/top_decoration.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemInventoryScreen extends StatefulWidget {
  ItemInventoryScreen({super.key, required this.inventory});

  final Inventory inventory;
  bool isFromCamera = false;

  @override
  State<ItemInventoryScreen> createState() => _ItemInventoryScreenState();
}

class _ItemInventoryScreenState extends State<ItemInventoryScreen> {
  void _navigateBack() {
    if (widget.isFromCamera) {
      Navigator.pushReplacementNamed(context, "/home");
      return;
    }
    Navigator.pop(context);
  }

  Widget _buildInfo(String title, String info) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: Text(
            title,
            style: TextStyle(
              fontFamily: 'inter-semibold',
              fontSize: 8.sp,
              color: const Color(0xFF777777),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: 10.w, right: 10.w),
          child: Text(
            info,
            style: TextStyle(
              color: const Color(0xFF777777),
              height: 1.5,
              fontSize: 7.sp,
              fontFamily: 'inter-regular',
            ),
          ),
        )
      ],
    );
  }

  Widget _buildDiviver() {
    return Divider(
      color: const Color(0xFFDFDFDF),
      height: 10.h,
      thickness: 0.7.sp,
      indent: 0,
      endIndent: 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    Inventory inventory = widget.inventory;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        toolbarHeight: 0,
        backgroundColor: const Color(0xFFF8F8F8),
        scrolledUnderElevation: 0,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TopDecoration(
            title: "Acerca del bien\nEscaneado",
            subtitle: "\nBien ${inventory.shortName.name}",
            onButtonTab: _navigateBack,
          ),
          SizedBox(height: 10.h),
          Center(
            child: Image(
              image: widget.inventory.shortName.icon,
              width: 55.w,
              height: 55.h,
              color: const Color(0xFF960E53),
            ),
          ),
          SizedBox(height: 5.h),
          Expanded(
            child: ListView(
              children: [
                _buildInfo('Numero de Inventario', inventory.numInventory),
                _buildDiviver(),
                _buildInfo("Trabajador", inventory.workerName),
                _buildDiviver(),
                _buildInfo("Area asignada", inventory.area),
                _buildDiviver(),
                Row(
                  children: [
                    SizedBox(
                      width: 90.w,
                      child: _buildInfo("Nota", inventory.note),
                    ),
                    _buildInfo(
                      "Estado",
                      StringUtils.formatStatus(inventory.status),
                    ),
                  ],
                ),
              ],
            ),
          ),
          //     const Spacer(),
          const BottomDecoration(),
        ],
      ),
    );
  }
}
