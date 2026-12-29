import 'package:studyville/widget/rs_app_bar.dart';
import 'package:studyville/widget/rs_lottie.dart';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:studyville/widget/styles/rs_style.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constant/rs_c.dart';
import '../constant/rs_im.dart';
import '../utils/rs_s_s.dart';

class CBTLoaderProgress extends StatelessWidget {
  const CBTLoaderProgress();

  @override
  Widget build(BuildContext context) {
    bool isAnroid = defaultTargetPlatform == TargetPlatform.android;

    return Container(
      // color: Colors.white,
      child: Stack(
        children: <Widget>[
          Center(
            child: Container(
              child: Padding(
                padding: const EdgeInsets.all(0.0),
                // child: getIcon("1"),
                child: "".isEmpty
                    ? Image.asset(
                  RSIMethod.loaderIcon,
                  height: 250,
                  width: 250,
                )
                    : Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: NetworkImage(""),
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LoadingOverlay extends StatelessWidget {
  final Widget? child;
  final bool? isLoading;

  const LoadingOverlay({Key? key, this.isLoading, @required this.child})
    : assert(child != null),
      super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isLoading!) {
      return Center(child: CircularProgressIndicator());
    }
    return child!;
  }
}

class EmptyWidget extends StatelessWidget {
  final String? msg;
  final String? retryText;
  final bool showImage;
  final bool retryTextBold;
  final String? appbarText;
  final VoidCallback? retry;

  const EmptyWidget({
    this.msg,
    this.retry,
    this.retryText,
    this.appbarText,
    this.showImage = true,
    this.retryTextBold = true,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return appbarText == null
        ? _getBody()
        : Scaffold(
            appBar: CbtAppBar(
              title: appbarText!,
              onBackData: () {
                Get.back();
              },
            ),
            body: _getBody(),
          );
  }

  Widget _getBody() {
    return Container(
      alignment: Alignment.center,
      padding: EdgeInsets.only(bottom: showImage ? 45 : 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const SizedBox(height: 16),
         /* showImage
              ? Image.asset(RSIMethod.emptyImg, height: 100)
              : */AppLottie.emptyBox.build(height: 175),
          if (msg != null)
            Padding(
              padding: const EdgeInsets.only(
                top: 16,
                bottom: 12,
                left: 20,
                right: 20,
              ),
              child: RSText(
                msg!,
                maxLine: 10,
                mSize: 20,
                color: Colors.black,
                textAlign: TextAlign.center,
              ),
            ),
          if (retry != null)
            OutlinedButton.icon(
              icon: const Icon(Icons.refresh_outlined),
              label: RSText(retryText ?? "Retry", mBold: retryTextBold),
              onPressed: retry,
            ),
        ],
      ),
    );
  }
}

class CustomFailedState extends StatelessWidget {
  final String errorMessage;
  final String? title;
  final Function()? retryFunc;
  final bool showImage;
  final bool showAppBar;
  final Function()? closeFunc;
  final String retryBtnText;

  const CustomFailedState({
    Key? key,
    this.errorMessage = "",
    this.showAppBar = true,
    this.showImage = true,
    this.retryBtnText = "Retry",
    this.retryFunc,
    this.closeFunc,

    this.title,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Size pgSize = MediaQuery.of(context).size;
    return ScaffoldBgWrapper(
      child: Scaffold(
        backgroundColor: RSColor.transparent,
        appBar: showAppBar
            ? AppBar(
                backgroundColor: Colors.teal,
                automaticallyImplyLeading: false,
                title: Text(title ?? "Error"),
                elevation: 0.0,
                actions: [
                  if (this.closeFunc != null)
                    IconButton(
                      icon: Icon(Icons.close, color: Colors.white),
                      onPressed: this.closeFunc,
                    )
                  else
                    CloseButton(),
                ],
              )
            : null,
        body: Scrollbar(
          child: SingleChildScrollView(
            child: Column(
              children: [
                // if (showImage)
                //   Image.asset(
                //     RSIMethod.uploadDownload,
                //     width: MediaQuery.of(context).size.width / 2,
                //     height: MediaQuery.of(context).size.width / 2,
                //   ),
                Container(
                  height: MediaQuery.of(context).size.height * 0.25,
                  alignment: Alignment.center,
                  margin: EdgeInsets.only(
                    top: ReoSparkSize.getSize(48, context),
                    bottom: ReoSparkSize.getSize(16, context),
                    left: ReoSparkSize.getSize(16, context),
                    right: ReoSparkSize.getSize(16, context),
                  ),
                  width: double.infinity,
                  child: RSText(
                    "${this.errorMessage}",
                    style: TStyle.f24_R.styleWith(color: Colors.red),
                  ),
                ),
                if (this.retryFunc != null)
                  CupertinoButton.filled(
                    borderRadius: BorderRadius.circular(30),
                    // color: Colors.grey.shade50,
                    onPressed: this.retryFunc,
                    child: Text(retryBtnText),
                  ),
                SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ScaffoldBgWrapper extends StatelessWidget {
  Scaffold child;

  ScaffoldBgWrapper({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          top: 0,
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(color: const Color(0xffECECEC)),
        ),
        Align(
          alignment: Alignment.topRight,
          child: Container(
            height: Get.width * 0.6,
            width: Get.width * 0.6,
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                radius: 0.5,
                center: Alignment.center,
                colors: [
                  Color(0xffD1FFDA),
                  Color(0xffD1FFDA),
                  Color(0xffECECEC),
                ],
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class CustomRowColumn extends StatelessWidget {
  final List<Widget> children;
  final int columns;
  final double rowSpacing; // Spacing between rows
  final double columnSpacing; // Spacing between columns

  CustomRowColumn({
    required this.children,
    required this.columns,
    this.rowSpacing = 8.0, // Default row spacing
    this.columnSpacing = 8.0, // Default column spacing
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> rows = [];
    for (int i = 0; i < children.length; i += columns) {
      // Get the current row's children
      List<Widget> rowChildren = children.sublist(
        i,
        (i + columns > children.length) ? children.length : i + columns,
      );

      // Add SizedBox widgets for missing items in the row
      while (rowChildren.length < columns) {
        rowChildren.add(const SizedBox.shrink());
      }

      // Create a Row with spacing between columns
      rows.add(
        Padding(
          padding: EdgeInsets.only(
            bottom: i + columns < children.length ? rowSpacing : 0,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: rowChildren.asMap().entries.map((entry) {
              final index = entry.key;
              final child = entry.value;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < columns - 1 ? columnSpacing : 0,
                  ),
                  child: child,
                ),
              );
            }).toList(),
          ),
        ),
      );
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: rows,
    );
  }
}
