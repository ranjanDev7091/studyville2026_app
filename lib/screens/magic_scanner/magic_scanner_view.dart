
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../constant/rs_c.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'magic_scanner_controller.dart';

class MagicScannerView extends GetView<MagicScannerController> {
  const MagicScannerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F1E8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Get.back(),
                  child: Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      color: RSColor.primary,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child:  Icon(Icons.arrow_back, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "🪄",
                style: TextStyle(fontSize: 45),
              ),

              const SizedBox(height: 10),

              RSText(
                "Magic Scanner",
                style: TStyle.f30_R.styleWith(
                  fontWeight: FontWeight.w900,
                ),
              ),

              const SizedBox(height: 10),

              RSText(
                "Point your camera at QR code",
                style: TStyle.f12_B.styleWith(
                  color: RSColor.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const SizedBox(height: 30),

              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Obx(() {
                    if (!controller.hasPermission.value) {
                      return Center(
                        child: RSText(
                          "Camera permission required",
                          style: TStyle.f16_B.styleWith(
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      );
                    }

                    return ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: MobileScanner(
                        controller: controller.scannerController,
                        onDetect: controller.onDetect,
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 15),

              Obx(
                    () => controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : RSText(
                  controller.isScanning.value
                      ? "Checking QR..."
                      : "Ready to scan ✨",
                  style: TStyle.f12_B.styleWith(
                    color:RSColor.primary,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}