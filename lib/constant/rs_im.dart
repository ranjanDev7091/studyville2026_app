import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_utils/src/platform/platform.dart';
import 'package:image_network/image_network.dart';

abstract class RSIMethod {
  static String imageExt(String path) => "assets/images/$path";

  static String get cbtLogo => imageExt("web-studyville-logo.png");

  static String get logo => imageExt("web-studyville-logo.png");

  static String get loaderIcon => imageExt("web-studyville-logo.png");

  static String get advisor_ai => imageExt("advisor_ai.png");

  static String get advisor_ai_logo => imageExt("advisor_ai_logo.png");


  static String get computer => imageExt("computer.png");

  static String get vector12 => imageExt("vector12.png");

  static String get advisor => imageExt("advisor.png");

  static String get simulation => imageExt("sml_png.png");

  static String get video => imageExt("watch_video.png");

  static String get pdf => imageExt("flip_book.png");

  static String get activity => imageExt("activity_img.png");

  static String get tg => imageExt("tg_image.png");

  static Widget getImagePreview(String url, {BoxFit boxFit = BoxFit.none}) {
    return url.contains("http") ? getNetworkImage(url) : getLocalImage(url);
  }

  static Widget getNetworkImage(String url, {BoxFit boxFit = BoxFit.cover}) {
    return GetPlatform.isAndroid || GetPlatform.isAndroid
        ? CachedNetworkImage(
            fit: boxFit,
            imageUrl: url,
            placeholder: (context, url) => Center(
              child: SizedBox(
                height: 25,
                width: 24,
                child: Platform.isIOS
                    ? const CupertinoActivityIndicator()
                    : const CircularProgressIndicator(strokeWidth: 2.5),
              ),
            ),
            errorWidget: (context, url, error) => const Icon(Icons.error),
          )
        : ImageNetwork(
            image: url,
            // imageCache: CachedNetworkImageProvider(imageUrl),
            height:
                GetPlatform.isWeb ||
                    GetPlatform.isDesktop ||
                    GetPlatform.isWindows
                ? 100
                : 150,
            width:
                GetPlatform.isWeb ||
                    GetPlatform.isDesktop ||
                    GetPlatform.isWindows
                ? 100
                : 150,
            duration: 1500,
            curve: Curves.easeIn,
            onPointer: true,
            debugPrint: false,
            // fullScreen: false,
            fitAndroidIos: BoxFit.cover,
            fitWeb: BoxFitWeb.cover,
            onLoading: const CircularProgressIndicator(color: Colors.teal),
            onError: const Icon(Icons.error, color: Colors.red),
            borderRadius: BorderRadius.circular(70),
            onTap: () {
              // showDialog(
              //     context: context,
              //     builder: (_) => const AlertDialog(
              //       content: Text("©gabrielpatricksouza"),
              //     ));
              // debugPrint("©gabriel_patrick_souza");
            },
          );
  }

  static Widget getLocalImage(String url, {BoxFit boxFit = BoxFit.none}) {
    return Image.file(File(url));
  }
}
