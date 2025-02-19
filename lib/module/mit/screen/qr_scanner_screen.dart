import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mark_app/helper/shared_preference.dart';
import 'package:mark_app/module/mit/controller/mit_controller.dart';
import 'package:mark_app/utils/app_colors.dart';
import 'package:mark_app/widgets/loading_widget.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QRScannerScreen extends StatefulWidget {
  const QRScannerScreen({super.key});

  @override
  State<QRScannerScreen> createState() => _QRScannerScreenState();
}

class _QRScannerScreenState extends State<QRScannerScreen> {
  final MitController mitController = Get.find();
  final MobileScannerController controller = MobileScannerController(
    autoStart: true,
  );

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Obx(
        () => mitController.isConnectWithRlLoading.value
            ? loadingWidget()
            : MobileScanner(
                controller: controller,
                onDetect: (BarcodeCapture capture) {
                  final List<Barcode> barcodes = capture.barcodes;
                  for (final barcode in barcodes) {
                    if (barcode.rawValue != null) {
                      final String code = barcode.rawValue!;
                      mitController.connectWithRlController(
                          rlID: code ?? '', userID: AppSharedPreference.getUserId ?? -1);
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
