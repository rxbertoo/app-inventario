import 'package:app_economia/models/inventory.dart';
import 'package:app_economia/screens/home/item/widget/item_check_box.dart';
import 'package:app_economia/screens/home/item/item_inventory_screen.dart';
import 'package:app_economia/widgets/animated_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemInventory extends StatelessWidget {
  const ItemInventory({super.key, required this.inventory});

  final Inventory inventory;

  void _navigateToItem(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ItemInventoryScreen(inventory: inventory),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(height: 2.5.h),
        AnimatedButton(
          width: 145.w,
          height: 25.w,
          colorDarken: true,
          onPressed: () {
            _navigateToItem(context);
          },
          widget: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(width: 6.w),
              ItemCheckBox(inventory: inventory),
              SizedBox(width: 4.w),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 100.w,
                    child: Text(
                      inventory.name,
                      softWrap: true,
                      style: TextStyle(
                        color: const Color(0xFF777777),
                        fontSize: 8.sp,
                        height: 1.0,
                        fontFamily: 'inter-semibold',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  Text(
                    inventory.numInventory,
                    style: TextStyle(
                      color: const Color(0xFF777777),
                      fontSize: 7.sp,
                      fontFamily: 'inter-regular',
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Icon(
                Icons.arrow_forward_ios_rounded,
                color: const Color(0xFFBCBCBC),
                size: 10.sp,
              ),
              SizedBox(width: 5.w),
            ],
          ),
          decoration: BoxDecoration(
            color: Colors.white,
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
        SizedBox(height: 2.5.h)
      ],
    );
  }
}
