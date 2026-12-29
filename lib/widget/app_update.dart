import 'dart:math';
import 'package:studyville/constant/rs_c.dart';
import 'package:studyville/widget/rs_lottie.dart';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:studyville/widget/styles/rs_style.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AppUpdateScreen extends StatefulWidget {
  String title;
  String message;
  String image;

  AppUpdateScreen({
    required this.title,
    required this.message,
    this.image = "",
  });

  @override
  _AppUpdateScreenState createState() =>
      _AppUpdateScreenState(title: title, message: message, image: image);
}

class _AppUpdateScreenState extends State<AppUpdateScreen>
    with SingleTickerProviderStateMixin {
  final Random random = Random();

  String title;
  String message;
  String image;

  _AppUpdateScreenState({this.title = "", this.message = "", this.image = ""});

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: RSColor.primary,
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40.0,
                    vertical: 20,
                  ),
                  child: RSText(
                    title,
                    maxLine: 10,
                    style: TStyle.f40_R.styleWith(color: Colors.white),
                  ),
                ),
                SizedBox(height: 50),

                AppLottie.app_update.build(height: 200, repeat: true),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50.0,
                    vertical: 20,
                  ),
                  child: RSText(
                    message,
                    maxLine: 4,
                    style: TStyle.f20_B.styleWith(color: Colors.white),
                  ),
                ),

                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _launchURL(image);
                  },
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
                    backgroundColor: Color(0xff7c580c),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(35),
                    ),
                  ),
                  child: RSText(
                    "OK",
                    style: TStyle.f16_B.styleWith(color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  _launchURL(String url1) async {
    final Uri url = Uri.parse(url1);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}
