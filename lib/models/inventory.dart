import 'package:app_economia/components/string_utils.dart';
import 'package:app_economia/models/enums/short_name.dart';

class Inventory {
  String inventoryId;
  String numInventory;
  ShortName shortName;
  String name;
  String workerName;
  String note;
  String area;
  String status;

  Inventory({
    required this.inventoryId,
    required this.numInventory,
    required this.shortName,
    required this.name,
    required this.note,
    required this.status,
    required this.area,
    required this.workerName,
  });

  factory Inventory.fromJson(Map<String, dynamic> json) {
    json.forEach((key, value) {
      if (value == null) {
        json[key] = '';
      }
    });

    return Inventory(
      inventoryId: json['inventory_id'],
      numInventory: json['num_inventory'],
      shortName: ShortName.fromString(json['short_name']),
      name: StringUtils.capitalize(json['name']),
      note: json['note'],
      workerName: StringUtils.capitalize(json['worker_name']),
      area: json['area'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() => {
        'inventory_id': inventoryId,
        'num_inventory': numInventory,
        'short_name': shortName,
        'name': name,
        'worker_name': workerName,
        'note': note,
        'area': area,
        'status': status,
      };
}
