import 'dart:async';
import 'dart:convert';

import 'package:app_economia/components/server_info.dart';
import 'package:app_economia/models/inventory.dart';
import 'package:app_economia/screens/home/item/item_inventory_screen.dart';
import 'package:app_economia/widgets/alert_banner.dart';
import 'package:audioplayers/audioplayers.dart';

import 'package:flutter/material.dart';

import 'package:http/http.dart' as http;
import 'package:qr_code_scanner/qr_code_scanner.dart';

class InventoryProvider extends ChangeNotifier {
  int filterSelected = 1;

  void update() {
    notifyListeners();
  }

  Future<List<Inventory>> fetchInventory(String userId) async {
    final map = {
      1: "${ServerInfo.address}/api/inventory/user/$userId",
      2: "${ServerInfo.address}/api/inventory/user/$userId/uncaptured",
      3: "${ServerInfo.address}/api/inventory/user/$userId/captured",
    };

    final response = await http.get(
      Uri.parse(map[filterSelected]!),
      headers: {
        'API-TOKEN': ServerInfo.token,
      },
    );

    if (response.statusCode == 200) {
      final List<dynamic> inventories = json.decode(response.body);
      return inventories.map((e) => Inventory.fromJson(e)).toList();
    } else {
      throw Exception('Failed to load inventory');
    }
  }

  Future<void> captureItem(
      String numInventory, String status, BuildContext context) async {
    final response = await http.post(
      Uri.parse("${ServerInfo.address}/api/capture"),
      body: {
        "no_inventory": numInventory,
        "status": status,
      },
      headers: {
        'API-TOKEN': ServerInfo.token,
      },
    );

    if (response.statusCode == 200) {
      notifyListeners();
    }
  }

  void captureItemQR(BuildContext context, String inventoryId, String userId,
      QRViewController controller) async {
    try {
      final response = await http.post(
        Uri.parse("${ServerInfo.address}/api/captureqr"),
        body: {
          'no_inventory': inventoryId,
          'user_id': userId,
        },
        headers: {
          'API-TOKEN': ServerInfo.token,
        },
      );

      if (response.statusCode == 404) {
        AlertBanner.showAlert(
          context,
          "Bien no encontrado",
          "Asegurate que el QR sea valido",
          Icons.error_outline,
        );
        return;
      }

      if (response.statusCode == 403) {
        AlertBanner.showAlert(
          context,
          "De otro trabajador",
          "El bien no es de este trabajador",
          Icons.supervisor_account_rounded,
        );
        return;
      }

      if (response.statusCode == 402) {
        AlertBanner.showAlert(
          context,
          "Bien ya capturado",
          "Ya se encuentra capturado",
          Icons.error_outline,
        );
        return;
      }

      final player = AudioPlayer();
      await player.play(AssetSource("sounds/success.wav"));

      AlertBanner.showAlert(
        context,
        "Se ha capturado",
        "Bien capturado correctamente",
        Icons.done_rounded,
      );

      notifyListeners();
    } catch (e) {
      AlertBanner.showAlert(
        context,
        "Ha ocurrido un error",
        "Conexion con el servidor ",
        Icons.wifi_tethering_off_rounded,
      );
    } finally {
      Future.delayed(const Duration(seconds: 1), () {
        controller.resumeCamera();
      });
    }
  }

  void captureInfoQR(BuildContext context, String inventoryId,
      QRViewController controller) async {
    try {
      final response = await http.post(
        Uri.parse("${ServerInfo.address}/api/inventory"),
        body: {'no_inventory': inventoryId},
        headers: {
          'API-TOKEN': ServerInfo.token,
        },
      );

      if (response.statusCode == 404) {
        AlertBanner.showAlert(
          context,
          "Bien no encontrado",
          "Asegurate que el QR sea valido",
          Icons.error_outline,
        );
        return;
      }
      final responseData = json.decode(response.body);
      final inventory = Inventory.fromJson(responseData);

      ItemInventoryScreen screen = ItemInventoryScreen(inventory: inventory);
      screen.isFromCamera = true;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => screen,
        ),
      );
    } catch (e) {
      AlertBanner.showAlert(
        context,
        "Ha ocurrido un error",
        "Conexion con el servidor ",
        Icons.wifi_tethering_off_rounded,
      );
    } finally {
      Future.delayed(const Duration(seconds: 1), () {
        controller.resumeCamera();
      });
    }
  }
}
