import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScanBookScreen extends StatefulWidget {
  const ScanBookScreen({super.key});

  @override
  State<ScanBookScreen> createState() => _ScanBookScreenState();
}

class _ScanBookScreenState extends State<ScanBookScreen> {

  bool isScanComplete = false;

  final MobileScannerController controller = MobileScannerController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Scan Barcode"),
      ),

      body: MobileScanner(
        controller: controller,

        onDetect: (capture) async {

          if (isScanComplete) return;

          final List<Barcode> barcodes = capture.barcodes;

          for (final barcode in barcodes) {

            final String? code = barcode.rawValue;

            if (code != null) {

              isScanComplete = true;

              await controller.stop();
print('COde??????????????$code');
              Get.back(result: code);

              break;
            }
          }
        },
      ),
    );
  }
}