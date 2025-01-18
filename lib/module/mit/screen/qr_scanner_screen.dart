import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:mark_app/module/mit/screen/congratulations_screen.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../utils/navigation/navigation.dart';

class QRScannerScreen extends StatelessWidget {
  const QRScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Expanded(
        child: MobileScanner(
          onDetect: (BarcodeCapture capture) {
            final List<Barcode> barcodes = capture.barcodes;
            for (final barcode in barcodes) {
              if (barcode.rawValue != null) {
                final String code = barcode.rawValue!;
                Navigator.pop(context); // Close scanner screen
                Get.toNamed(Routes.congratulationsScreen);
                break; // Process only the first detected barcode
              }
            }
          },
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
