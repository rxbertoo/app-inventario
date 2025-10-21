import 'package:app_economia/components/server_info.dart';
import 'package:app_economia/widgets/alert_banner.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:qr_code_scanner/qr_code_scanner.dart';
import 'dart:convert';

class AuthServices {
  /*
  * This function is used to login the user
  */
  static Future<void> loginUser(String userId) async {}

  /*
  * This function is used to capture the QR code and send the data to the server
  */
  static Future<void> captureQR(
      BuildContext context, String number, QRViewController controller) async {
    try {
      final response = await http.post(
          Uri.parse("${ServerInfo.address}/api/loginqr"),
          body: {'no_inventario': number});

      if (response.statusCode != 200) {
        AlertBanner.showAlert(context, "Algo salio mal", "Bien no encontrado",
            FluentIcons.info_48_regular);
        return;
      }

      final responseData = json.decode(response.body);
      final inventory = responseData['inventory'];

      String status = inventory['status'].toString();

      if (status == "1") {
        AlertBanner.showAlert(
          context,
          "Ya esta capturado",
          "El bien ya se encuentra capturado",
          FluentIcons.info_48_regular,
        );
        return;
      }

      final player = AudioPlayer();
      await player.play(AssetSource('sounds/success.mp3'));

      AlertBanner.showAlert(
        context,
        "Se ha capturado",
        "El bien capturo correctamente",
        Icons.done_rounded,
      );
    } catch (e) {
      AlertBanner.showAlert(
        context,
        "Algo salio mal",
        "Error de conexion",
        FluentIcons.info_48_regular,
      );
    } finally {
      Future.delayed(const Duration(seconds: 1), () {
        controller.resumeCamera();
      });
    }
  }
}
