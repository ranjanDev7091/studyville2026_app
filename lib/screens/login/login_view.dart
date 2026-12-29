
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../constant/rs_app_bar.dart';
import '../../constant/rs_c.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'login_controller.dart';


class LoginView extends GetView<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: studyvilleAppBar(
        showAccount: false
      ),
      backgroundColor: const Color(0xffF5F1E8),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            keyboardDismissBehavior:
            ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.only(
              bottom: MediaQuery
                  .of(context)
                  .viewInsets
                  .bottom,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 380,
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 35,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(40),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.08),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),

                  child: Obx(
                        () =>
                    controller.isOtpSent.value
                        ? otpView()
                        : loginView(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget loginView() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 4),
            color: const Color(0xffFFE9A9),
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.8),
                offset: Offset(-6, -6),
                blurRadius: 10,
                spreadRadius: 1,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                offset: const Offset(6, 6),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: const Center(
            child: Text(
              "👋",
              style: TextStyle(fontSize: 25),
            ),
          ),
        ),

        const SizedBox(height: 24),

        RSText(
          "Login",
          style: TStyle.f20_B.styleWith(
              fontWeight: FontWeight.w700, color: RSColor.cbtBlack
          ),
        ),

        const SizedBox(height: 8),

        RSText(
          "Join the Magic Club! ✨",
          style: TStyle.f16_B.styleWith(
              fontWeight: FontWeight.w600,
              color: RSColor.cboPrimaryDark
          ),
        ),

        const SizedBox(height: 45),
        Container(
          height: 50,
          child: TextField(
            controller: controller.emailController,
            cursorColor: RSColor.primary,
            keyboardType: TextInputType.number,
            inputFormatters: [
              LengthLimitingTextInputFormatter(10),
              FilteringTextInputFormatter.digitsOnly,
            ],

            textAlignVertical: TextAlignVertical.center,

            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xffF4F4F4),

              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),

              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide(
                  color: RSColor.primary,
                  width: 2,
                ),
              ),

              prefixIcon: Icon(
                Icons.phone_outlined,
                color: RSColor.primary,
                size: 24,
              ),

              hintText: "Phone Number",

              contentPadding: EdgeInsets.symmetric(vertical: 18),

              hintStyle: const TextStyle(
                color: Colors.grey,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),

            style: TStyle.f16_B.styleWith(
              fontWeight: FontWeight.w700,
                color: RSColor.cboPrimaryDark
            ),
          ),
        ),

        const SizedBox(height: 38),

        // BUTTON
        InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            controller.login();
          },
          child: Container(
            height: 55,
            decoration: BoxDecoration(
               color: RSColor.primary,
              border: Border.all(color: Colors.white, width: 4),
              // color:  Color(0xffFFE9A9),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                // light shadow (top-left)
                BoxShadow(
                  color: Colors.white.withOpacity(0.8),
                  offset: const Offset(-6, -6),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  offset: const Offset(6, 6),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Center(
              child: controller.isLoading.value
                  ? const SizedBox(
                height: 28,
                width: 28,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 3,
                ),
              )
                  : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RSText(
                    "Get Magic Code",
                    style: TStyle.f20_B.styleWith(
                      color: RSColor.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(
                    Icons.rocket_launch_rounded,
                    color: Colors.white,
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }


  Widget otpView() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        Align(
          alignment: Alignment.topRight,
          child: InkWell(
            onTap: () {
              controller.backToLogin();
            },
            child: Container(
              height: 30,
              width: 30,
              decoration: BoxDecoration(
                color: Color(0xffF1F1F1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.close,
                color: RSColor.primary,
              ),
            ),
          ),
        ),

        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white, width: 4),
            color: RSColor.primary,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.white.withOpacity(0.8),
                offset: const Offset(-6, -6),
                blurRadius: 10,
                spreadRadius: 1,
              ),
              BoxShadow(
                color: Colors.black.withOpacity(0.15),
                offset: const Offset(6, 6),
                blurRadius: 10,
                spreadRadius: 1,
              ),
            ],
          ),
          child: const Center(
            child: Icon(
              Icons.lock,
              color: Colors.white,
              size: 25,
            ),
          ),
        ),

        const SizedBox(height: 22),

        RSText(
          "Enter OTP",
          style: TStyle.f20_B.styleWith(
              fontWeight: FontWeight.w700,
              color: RSColor.cbtBlack
          ),
        ),

        const SizedBox(height: 12),

        // RSText(
        //   "+91 ${controller.emailController.text}",
        //   style: TStyle.f16_B.styleWith(
        //     color: RSColor.cboPrimaryDark,
        //     fontWeight: FontWeight.w700,
        //   ),
        // ),

        Column(
          children: [
            RSText(
              "We sent a magic code to",
              style: TStyle.f14_B.styleWith(
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 4),
            RSText(
              "+91 ${controller.emailController.text}",
              style: TStyle.f16_B.styleWith(
                color: RSColor.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),


        const SizedBox(height: 35),
        Container(
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xffF4F4F4),
            borderRadius: BorderRadius.circular(18),
          ),
          child: TextField(
            controller: controller.otpController,
            cursorColor: RSColor.primary,
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            inputFormatters: [
              LengthLimitingTextInputFormatter(6),
              FilteringTextInputFormatter.digitsOnly,
            ],
            style: TextStyle(
              letterSpacing: 10,
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: "C o d e",
            ),
          ),
        ),

        const SizedBox(height: 38),

        InkWell(
          borderRadius: BorderRadius.circular(30),
          onTap: () {
            controller.verifyOtp();
          },
          child: Container(
            height: 55,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.white, width: 4),
              borderRadius: BorderRadius.circular(18),
              color: RSColor.primary,
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withOpacity(0.8),
                  offset: const Offset(-6, -6),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  offset: const Offset(6, 6),
                  blurRadius: 10,
                  spreadRadius: 1,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RSText(
                  "Verify & Login",
                  style: TStyle.f20_B.styleWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class PremiumBorderEffect extends StatefulWidget {
  final Widget child;

  const PremiumBorderEffect({super.key, required this.child});

  @override
  State<PremiumBorderEffect> createState() => _PremiumBorderEffectState();
}

class _PremiumBorderEffectState extends State<PremiumBorderEffect>
    with SingleTickerProviderStateMixin {

  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {

        double opacity = 0.6 + (0.4 * (1 - _controller.value));

        return Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: Colors.white.withOpacity(opacity),
              width: 2,
            ),
          ),
          child: Stack(
            children: [
              child!,
              Positioned.fill(
                child: IgnorePointer(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Transform.translate(
                      offset: Offset(
                          (_controller.value * 100) - 100, 0),
                      child: Container(
                        width: 50,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Colors.white.withOpacity(0.4),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}