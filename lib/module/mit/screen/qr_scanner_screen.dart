import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/module/mit/screen/congratulations_screen.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../utils/navigation/navigation.dart';
import '../../home/controller/home_controller.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  final MitController mitController = Get.put(MitController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: MobileScanner(
        onDetect: (BarcodeCapture capture) {
          final List<Barcode> barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            if (barcode.rawValue != null) {
              final String code = barcode.rawValue!;
              Navigator.pop(context); // Close scanner screen
              mitController.connectWithRlController(
                  rlID: AppSharedPreference.getRoleId ?? -1,
                  userID: AppSharedPreference.getUserId ?? -1);
              break; // Process only the first detected barcode
            }
          }
        },
        fit: BoxFit.cover,
      ),
    );
  }
}
