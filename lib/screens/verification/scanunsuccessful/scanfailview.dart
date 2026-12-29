import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../app_route/app_pages.dart';

class ScanfailView extends StatelessWidget {
  const ScanfailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow.shade200,
      ),
      body: Container(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20.0),
                child: Image.asset(
                  'assets/images/fails.png',
                  height: MediaQuery.of(context).size.height *
                      0.3, // Adjusted height
                  width: Get.width,
                  fit: BoxFit.cover,
                ),
              ),
              // Message Text
              Text(
                'Oops! Book not found. Would you like to enter details manually?',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontFamily: 'Arial', // Can be changed to another font family
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[700],
                ),
              ),
              // Buttons
              const SizedBox(height: 20), // Space between text and buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Manual Button
                  ElevatedButton(
                    onPressed: () {
                      // Add functionality for Manual entry
                      Get.offAllNamed(Routes.HOME);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green, // Button color
                      padding:
                          const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Manual Entry',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 20), // Space between buttons
                  // Cancel Button
                  ElevatedButton(
                    onPressed: () {
                      // Add functionality for Cancel action
                      Get.back(); // Goes back to the previous page
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors.redAccent.shade200, // Button color
                      padding:
                          const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
