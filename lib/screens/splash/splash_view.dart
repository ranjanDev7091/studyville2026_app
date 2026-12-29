
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import 'package:studyville/screens/splash/splash_controller.dart';

import '../../constant/rs_c.dart';
import '../../constant/rs_im.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(SplashController());

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: RSColor.primary,
        ),
        child: Center(
          child: TweenAnimationBuilder(
            tween: Tween(
              begin: .7,
              end: 1.0,
            ),
            duration: const Duration(seconds: 2),
            curve: Curves.elasticOut,
            builder: (context, scale, child) {
              return Transform.scale(
                scale: scale,
                child: child,
              );
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 190,
                  width: 190,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 40,
                        spreadRadius: 15,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.asset(
                      RSIMethod.logo,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) {
                        return Icon(
                          Icons.school,
                          size: 80,
                          color: RSColor.cboPrimaryDark,
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 35),

                const Text(
                  "StudyVille",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),

                const SizedBox(height: 12),

                Shimmer.fromColors(
                  baseColor: Colors.white54,
                  highlightColor: Colors.white,
                  child: const Text(
                    "Learning Made Smart",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 50),

                SizedBox(
                  width: 180,
                  child: Shimmer.fromColors(
                    baseColor: Colors.white24,
                    highlightColor: Colors.white,
                    child: Container(
                      height: 8,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}