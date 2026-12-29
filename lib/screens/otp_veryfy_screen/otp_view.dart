import 'package:studyville/constant/rs_im.dart';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import '../../constant/rs_c.dart';
import '../../constant/rs_m_c.dart';
import '../../rs_enum/rs_enum.dart';
import '../../utils/rs_a_i.dart';
import '../../widget/rs_l_e_f_sc.dart';
import '../../widget/styles/rs_style.dart';
import 'otp_controller.dart';

class OtpView extends GetView<OtpController> {
  late Size size;
  var mobile = Get.arguments!;

  OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.changeState.value ? getScaffW() : getScaffW());
  }

  Widget getScaffW() {
    if (controller.rsState.value == RSstate.LOADING) {
      return getLodingWidget();
    } else if (controller.rsState.value == RSstate.LOADED) {
      return getLodedWidget();
    } else {
      return CustomFailedState(errorMessage: RSMessage.pleaseTryAgain);
    }
  }

  Widget getLodedWidget() {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(RSIMethod.vector12),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Container(
                width: 400,
                height: 500,
                child: Center(
                  child: Card(
                    margin: EdgeInsets.symmetric(horizontal: 24, vertical: 1),
                    elevation: 5,
                    color: Colors.white.withOpacity(.7),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RSText(
                            'LOGIN',
                            style: TStyle.f30_R.styleWith(
                              color: RSColor.primary,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Container(
                            width: 42,
                            height: 2,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: const Color(0xFF000000),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Let's get started! We just need your phone number.",
                                    style: TextStyle(
                                      fontSize: 24,
                                      color: Color(0xFF004179),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  RSText(
                                    "Enter 4 digits verification code sent to you",
                                    maxLine: 2,
                                    mBold: true,
                                    textAlign: TextAlign.center,
                                    mSize: 24,
                                    color: const Color(0xFF827777),
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      RSText(
                                        "${Get.arguments}",
                                        maxLine: 2,
                                        mBold: true,
                                        textAlign: TextAlign.center,
                                        mSize: 22,
                                        color: const Color(0xFF292F83),
                                      ),
                                      const SizedBox(width: 6),
                                      InkWell(
                                        onTap: () {
                                          Get.back();
                                        },
                                        child: Icon(
                                          RsAppIcons.edit,
                                          color: Colors.grey,
                                          size: 24,
                                        ),
                                      ),
                                    ],
                                  ),
                                  OtpTextField(
                                    numberOfFields: 4,
                                    borderColor: const Color(0xFF6E0202),
                                    autoFocus: true,
                                    focusedBorderColor: const Color(0xFF052B77),
                                    clearText: controller.clearText.value,
                                    showFieldAsBox: true,
                                    fieldHeight: 70,
                                    fieldWidth: 60,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    textStyle: TStyle.f16_B.style,
                                    onCodeChanged: (String value) {},
                                    // handleControllers: (controllers) {},
                                    onSubmit: (String verificationCode) {
                                      controller.otpStr.value =
                                          verificationCode;
                                    }, // end onSubmit
                                  ),
                                  const SizedBox(height: 24),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      RSText(
                                        "Didn't receive the code? ",
                                        maxLine: 2,
                                        mBold: false,
                                        textAlign: TextAlign.center,
                                        mSize: 24,
                                      ),
                                      InkWell(
                                        onTap: () =>
                                            controller.resend(Get.arguments),
                                        child: Obx(
                                          () => Text(
                                            'Resend',
                                            style: TextStyle(
                                              color:
                                                  controller
                                                      .isButtonEnabled
                                                      .value
                                                  ? const Color(
                                                      0xFF06377B,
                                                    ) // Enabled color
                                                  : Colors.grey,
                                              // Disabled color
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        controller.timmer.value,
                                        style: const TextStyle(
                                          letterSpacing: 0.01,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  ElevatedButton(
                                    onPressed: () =>
                                        controller.login(Get.arguments),
                                    style: ButtonStyle(
                                      shape: WidgetStatePropertyAll(
                                        RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                      ),
                                      backgroundColor: WidgetStatePropertyAll(
                                        RSColor.primary,
                                      ),
                                    ),
                                    child: SizedBox(
                                      height: 50,
                                      child: Center(
                                        child: const Text(
                                          "Verify And Login",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 24,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: 24,
            left: 24,
            child: Card(
              color: RSColor.primary.withOpacity(.8),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(RSIMethod.logo, height: 100, width: 200),
              ),
            ),
          ),

          Positioned(
            bottom: 24,
            right: 24,
            child: Card(
              color: RSColor.primary.withOpacity(.8),
              child: Image.asset(RSIMethod.advisor, height: 100, width: 200),
            ),
          ),
        ],
      ),
    );
  }

  Widget getLodingWidget() {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(RSIMethod.vector12),
                fit: BoxFit.cover,
              ),
            ),
            child: Center(
              child: Container(
                width: 400,
                height: 500,
                child: Center(
                  child: Card(
                    margin: EdgeInsets.symmetric(horizontal: 24, vertical: 1),
                    elevation: 5,
                    color: Colors.white.withOpacity(.7),
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RSText(
                            'LOGIN',
                            style: TStyle.f30_R.styleWith(
                              color: RSColor.primary,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          Container(
                            width: 42,
                            height: 2,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: const Color(0xFF000000),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    "Let's get started! We just need your phone number.",
                                    style: TextStyle(
                                      fontSize: 24,
                                      color: Color(0xFF004179),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 24),
                                  RSText(
                                    "Enter 4 digits verification code sent to you",
                                    maxLine: 2,
                                    mBold: true,
                                    textAlign: TextAlign.center,
                                    mSize: 24,
                                    color: const Color(0xFF827777),
                                  ),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      RSText(
                                        "${Get.arguments}",
                                        maxLine: 2,
                                        mBold: true,
                                        textAlign: TextAlign.center,
                                        mSize: 22,
                                        color: const Color(0xFF292F83),
                                      ),
                                      const SizedBox(width: 6),
                                      InkWell(
                                        onTap: () {
                                          Get.back();
                                        },
                                        child: Icon(
                                          RsAppIcons.edit,
                                          color: Colors.grey,
                                          size: 24,
                                        ),
                                      ),
                                    ],
                                  ),
                                  OtpTextField(
                                    numberOfFields: 4,
                                    borderColor: const Color(0xFF6E0202),
                                    focusedBorderColor: const Color(0xFF052B77),
                                    clearText: controller.clearText.value,
                                    showFieldAsBox: true,
                                    fieldHeight: 60,
                                    fieldWidth: 60,
                                    inputFormatters: [
                                      FilteringTextInputFormatter.digitsOnly,
                                    ],
                                    textStyle: TStyle.f16_B.style,
                                    onCodeChanged: (String value) {},
                                    handleControllers: (controllers) {},
                                    onSubmit: (String verificationCode) {
                                      controller.otpStr.value =
                                          verificationCode;
                                    }, // end onSubmit
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      RSText(
                                        "Didn't receive the code? ",
                                        maxLine: 2,
                                        mBold: false,
                                        textAlign: TextAlign.center,
                                        mSize: 16,
                                      ),
                                      InkWell(
                                        onTap: () =>
                                            controller.resend(Get.arguments),
                                        child: Obx(
                                          () => Text(
                                            'Resend',
                                            style: TextStyle(
                                              color:
                                                  controller
                                                      .isButtonEnabled
                                                      .value
                                                  ? const Color(
                                                      0xFF06377B,
                                                    ) // Enabled color
                                                  : Colors.grey,
                                              // Disabled color
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                              decoration:
                                                  TextDecoration.underline,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Text(
                                        controller.timmer.value,
                                        style: const TextStyle(
                                          letterSpacing: 0.01,
                                          color: Colors.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  ElevatedButton(
                                    onPressed: () =>
                                        controller.login(Get.arguments),
                                    style: ButtonStyle(
                                      shape: WidgetStatePropertyAll(
                                        RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                      ),
                                      backgroundColor: WidgetStatePropertyAll(
                                        RSColor.primary,
                                      ),
                                    ),
                                    child: SizedBox(
                                      height: 50,
                                      child: Center(
                                        child: const CircularProgressIndicator(
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          Positioned(
            top: 24,
            left: 24,
            child: Card(
              color: RSColor.primary.withOpacity(.8),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(RSIMethod.logo, height: 100, width: 200),
              ),
            ),
          ),

          Positioned(
            bottom: 24,
            right: 24,
            child: Card(
              color: RSColor.primary.withOpacity(.8),
              child: Image.asset(RSIMethod.advisor, height: 100, width: 200),
            ),
          ),
        ],
      ),
    );
  }
}
