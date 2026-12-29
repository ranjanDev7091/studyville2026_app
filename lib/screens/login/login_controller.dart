import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:studyville/screens/login/register_provider.dart';
import '../../app_route/app_pages.dart';
import '../../constant/rs_m_c.dart';
import '../../db/cache/preference_handler.dart';
import '../../model/user_model.dart';
import '../../rs_controller/rs_controller.dart';
import '../../rs_enum/rs_enum.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../../utils/rs_m.dart';
import '../home/home_controller.dart';
import '../rc_book_click_master/books_click_event_binding.dart';
import '../rc_book_click_master/books_click_event_view.dart';

class LoginController extends RsController {
  final emailController = TextEditingController();
  final passController = TextEditingController();
  final otpController = TextEditingController();

  RxBool isOtpSent = false.obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    rsState.value = RSstate.LOADED;
  }

  Future<String> _getSafeToken() async {
    try {
      String? token;

      // FCM token read
      token = await prefHandler.getFCMToken();

      print("FCM Token => $token");

      // login token fallback
      if (token == null || token.trim().isEmpty) {
        token = await prefHandler.getLoginToken();

        print("Login Token => $token");
      }

      // final fallback
      if (token == null || token.trim().isEmpty) {
        token = DateTime.now().millisecondsSinceEpoch.toString();

        print("Generated Token => $token");
      }

      return token;
    } catch (e) {
      print("Token Error => $e");
      return DateTime.now().millisecondsSinceEpoch.toString();
    }
  }

  Future<void> login() async {
    if (isLoading.value) return;

    final mobile = emailController.text.trim();

    if (mobile.isEmpty) {
      _showError("Please Enter Mobile Number");
      return;
    }

    if (mobile.length != 10) {
      _showError("Please Enter Valid Mobile Number");
      return;
    }

    try {
      isLoading.value = true;

      if (!await MethodUtils.isInternetPresent()) {
        _showError(RSMessage.getNoInternetMsg);
        return;
      }

      final user = UserModel(
        prPhone: mobile,
        prPassword: passController.text.trim(),
        prToken: await _getSafeToken(),
      );

      RegisterProvider().loginUser(
        mobileType: "MOBILE",
        userModel: user,
        beforeSend: () {},

        onSuccess: (response) {
          isLoading.value = false;

          if (response.isSuccess) {
            isOtpSent.value = true;

            RSLTSAM.showSnack(
              title: "Success",
              message: "OTP Sent Successfully",
            );
          } else {
            _showError(response.errorCause);
          }
        },

        onError: (error) {
          _showError(error.toString());
        },
      );
    } catch (e) {
      _showError(e.toString());
    }
  }

  Future<void> verifyOtp() async {
    if (isLoading.value) return;

    final otp = otpController.text.trim();

    if (otp.isEmpty) {
      _showError("Enter OTP");
      return;
    }

    try {
      isLoading.value = true;

      final user = UserModel(
        prPhone: emailController.text.trim(),
        prPassword: otp,
        prToken: await _getSafeToken(),
      );

      RegisterProvider().verifiedOtp(
        mobileType: "MOBILE",
        userModel: user,
        beforeSend: () {},

        onSuccess: (response) async {

          isLoading.value = false;

          if (response.isSuccess) {

            // API se actual token nikalna
            String apiToken =
                response.resObject?.prToken ?? "";

            print("==============");
            print("API TOKEN => $apiToken");
            print("==============");

            // agar token blank hai to debug
            if(apiToken.isEmpty){
              _showError("API Token Empty");
              return;
            }

            // save real token
            await prefHandler.setLoginToken(apiToken);
            await prefHandler.setUserToken(apiToken);

            print(
                "Saved Token => ${await prefHandler.getLoginToken()}"
            );

            await prefHandler.setMobile(
              emailController.text.trim(),
            );

            await prefHandler.setLogIn(true);

            final homeController =
            Get.put(HomeController());

            await homeController.setUserDetails();

            await homeController.getFavouriteList(
              isFavBook: true,
            );

            Get.offAllNamed(
              Routes.START,
            );

          } else {
            _showError(response.errorCause);
          }
        },

        onError: (error) {
          _showError(error.toString());
        },
      );
    } catch(e) {
      _showError(e.toString());
    }
  }

  Future<void> _saveUserData() async {
    await prefHandler.setMobile(
      emailController.text.trim(),
    );

    await prefHandler.setLogIn(true);
  }

  void _navigateToNext(HomeController controller) {
    if (controller.booksData.isNotEmpty) {
      Get.offAll(
            () => BookClickEvent(
          controller.booksData.first,
        ),
        binding: BookClickEventBinding(),
      );
    } else {
      Get.offAllNamed(Routes.START);
    }
  }

  void _showError(String message) {
    isLoading.value = false;

    RSLTSAM.showSnack(
      title: "Alert!!",
      message: message,
    );
  }

  void backToLogin() {
    otpController.clear();
    isOtpSent.value = false;
  }

  @override
  void onClose() {
    emailController.dispose();
    passController.dispose();
    otpController.dispose();
    super.onClose();
  }
}