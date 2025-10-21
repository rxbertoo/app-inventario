import 'package:app_economia/models/inventory.dart';
import 'package:app_economia/providers/inventory_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ItemCheckBox extends StatefulWidget {
  const ItemCheckBox({super.key, required this.inventory});

  final Inventory inventory;

  @override
  State<ItemCheckBox> createState() => _ItemCheckBoxState();
}

class _ItemCheckBoxState extends State<ItemCheckBox> {
  bool _isChecked = false;

  @override
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isChecked = widget.inventory.status == "1";
  }

  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isChecked = !_isChecked;
        });
        _saveItem(_isChecked);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3.r),
          color: _isChecked ? const Color(0xFF960E53) : Colors.transparent,
          border: !_isChecked
              ? Border.all(
                  color: const Color(0xFF777777),
                  width: 0.8.w,
                )
              : Border.all(
                  color: Colors.transparent,
                  width: 0.8.w,
                ),
        ),
        child: SizedBox(
          width: 12.w,
          height: 12.w,
          child: Center(
            child: _isChecked
                ? Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 12.w,
                  )
                : null,
          ),
        ),
      ),
    );
  }

  void _saveItem(bool value) {
    InventoryProvider inventoryProvider = context.read<InventoryProvider>();
    inventoryProvider.captureItem(
        widget.inventory.numInventory, value ? "1" : "0", context);
  }
}
