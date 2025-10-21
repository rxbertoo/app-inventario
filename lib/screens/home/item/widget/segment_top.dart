import 'package:app_economia/providers/inventory_provider.dart';
import 'package:app_economia/widgets/animated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class SegmentTop extends StatefulWidget {
  const SegmentTop({super.key});

  @override
  State<SegmentTop> createState() => _SegmentTopState();
}

class _SegmentTopState extends State<SegmentTop> {
  int selected = 1;

  Widget _buildButton(String text, int id, double width) {
    return AnimatedButton(
      width: width,
      height: 17.w,
      colorDarken: true,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(4.r),
          color: selected == id
              ? const Color(0xFF960E53)
              : const Color(0xFFBCBCBC)),
      widget: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: selected == id ? 8.sp : 8.sp,
          fontFamily: 'inter-semibold',
        ),
      ),
      onPressed: () {
        setState(() {
          selected = id;
        });
        InventoryProvider inventoryProvider =
            Provider.of<InventoryProvider>(context, listen: false);
        inventoryProvider.filterSelected = id;
        inventoryProvider.update();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 18.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SizedBox(width: 8.w),
          _buildButton("Todos", 1, 30.w),
          SizedBox(width: 3.w),
          _buildButton("No Capturados", 2, 66.w),
          SizedBox(width: 3.w),
          _buildButton("Capturados", 3, 53.w),
        ],
      ),
    );
  }
}
