import 'package:flutter/material.dart';
import 'package:simple_barcode_scanner/enum.dart';
import 'package:simple_barcode_scanner/screens/io_device.dart';


class CustomSimpleBarcodeScannerPage extends StatelessWidget {
  final String lineColor;
  final String cancelButtonText;
  final bool isShowFlashIcon;
  final ScanType scanType;
  final String? appBarTitle;
  final bool? centerTitle;

  const CustomSimpleBarcodeScannerPage({
    super.key,
    this.lineColor = "#ff6666",
    this.cancelButtonText = "Cancel",
    this.isShowFlashIcon = false,
    this.scanType = ScanType.barcode,
    this.appBarTitle,
    this.centerTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitle ?? 'Scanner'),
        centerTitle: centerTitle ?? true,
      ),
      body: Stack(
        children: [
          // Barcode Scanner Widget
          BarcodeScanner(
            lineColor: lineColor,
            cancelButtonText: cancelButtonText,
            isShowFlashIcon: isShowFlashIcon,
            scanType: scanType,
            onScanned: (res) {
              Navigator.pop(context, res); // Pass the result back
            },
          ),
          // Custom Overlay
          Positioned.fill(
            child: GestureDetector(
              onTap: () {
                // You can add additional functionality here, if needed
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.black
                      .withOpacity(0.5), // Darken the area around the scanner
                  backgroundBlendMode: BlendMode.darken,
                ),
                child: Center(
                  child: Container(
                    width: 300,
                    height: 300,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.blue, width: 4),
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // Cancel Button positioned at the top left corner
          Positioned(
            top: 40,
            left: 20,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () {
                Navigator.pop(context); // Cancel and go back
              },
            ),
          ),
        ],
      ),
    );
  }
}
