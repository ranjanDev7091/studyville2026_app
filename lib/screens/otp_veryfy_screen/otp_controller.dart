import 'dart:async';
import 'dart:math';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../app_route/app_pages.dart';
import '../../constant/rs_m_c.dart';
import '../../db/cache/preference_handler.dart';
import '../../model/user_model.dart';
import '../../rs_controller/rs_controller.dart';
import '../../rs_enum/rs_enum.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../../utils/rs_m.dart';
import '../login/register_provider.dart';

class OtpController extends RsController {
  RxBool clearText = false.obs;
  RxBool isButtonEnabled = false.obs;
  RxString otpStr = "".obs;
  RxList<TextEditingController> controls = <TextEditingController>[].obs;



  Future<void> resend(String mobileNumber) async {
    String loginType = "MOBILE";

    var tokenFcm = await prefHandler.getUserToken();
      UserModel u = UserModel(
      prPhone: mobileNumber,
      prPassword: "",
      prToken: tokenFcm,
    );

    rsState.value = RSstate.LOADING;
    if (isButtonEnabled.value) {
      resetTimer();
    }

    try {
      if (await MethodUtils.isInternetPresent()) {
        RegisterProvider().loginUser(
          mobileType: loginType,
          userModel: u,
          beforeSend: () {},
          onSuccess: (apiResponse) async {
            if (apiResponse.isSuccess) {
              try {} catch (e) {
                RSLTSAM.showSnack(message: e.toString(), title: 'Alert!!');
              }
            } else {
              RSLTSAM.showSnack(
                message: apiResponse.errorCause,
                title: 'Alert!!',
              );
            }
            rsState.value = RSstate.LOADED;
            update();
          },
          onError: (error) {
            rsState.value = RSstate.FAILED;
            RSLTSAM.showSnack(message: error.toString(), title: 'Alert!!');
            update();
          },
        );
      } else {
        RSLTSAM.showSnack(
          message: RSMessage.getNoInternetMsg,
          title: 'Alert!!',
        );
      }
      rsState.value = RSstate.FAILED;
    } catch (e) {
      // CustomToast.errorToast("Error", "Error because : ${e.toString()}");
    }
  }

  Future<void> login(String mobileNumber) async {
    String loginType = "MOBILE";
    // if (otpStr.isEmpty) {
    //   errorMessage("Please Enter Otp");
    //   return;
    // }

    var tokenFcm = await prefHandler.getUserToken();
    UserModel u = UserModel(
      prPhone: mobileNumber,
      prPassword: otpStr.value,
      prToken: tokenFcm,
    );

    rsState.value = RSstate.LOADING;
    try {
      if (await MethodUtils.isInternetPresent()) {
        RegisterProvider().verifiedOtp(
          mobileType: loginType,
          userModel: u,
          beforeSend: () {},
          onSuccess: (apiResponse) async {
            if (apiResponse.isSuccess) {
              try {
                // veryfied();

                await prefHandler.setUserId(
                  apiResponse.resObject!.prEmployeeId!.toString(),
                );
                await prefHandler.setUserName(apiResponse.resObject!.prName!);
                await prefHandler.setISTGshow(
                  apiResponse.resObject!.prIsTgShow!,
                );

                await prefHandler.setUserImage(
                  apiResponse.resObject!.prProfilePic ?? "",
                );
                await prefHandler.setUserAddress(
                  apiResponse.resObject!.prAddress ?? "",
                );
                await prefHandler.setUserState(
                  apiResponse.resObject!.prState ?? "",
                );
                await prefHandler.setUserPincode(
                  apiResponse.resObject!.prPincode ?? "",
                );
                await prefHandler.setMobile(apiResponse.resObject!.prPhone!);
                await prefHandler.setLoginPin(apiResponse.resObject!.prToken!);
                await prefHandler.setUserToken(apiResponse.resObject!.prToken!);
                await prefHandler.setCompanyCode(
                  apiResponse.resObject!.prCompany?.prCompanyCode ?? "",
                );
                await prefHandler.setCompanyName(
                  apiResponse.resObject!.prCompany?.prCompanyName ?? "",
                );
                await prefHandler.setCompanyID(
                  apiResponse.resObject!.prCompany?.prCompanyId.toString() ??
                      "",
                );
                await prefHandler.setEmployeeCode(
                  apiResponse.resObject!.prEmployeeCode!,
                );
                // await prefHandler.setDesignationId(
                //     apiResponse.resObject!.prDesignation!.prDesignationId
                //         .toString() ?? "");
                // await prefHandler.setDesignationName(
                //     apiResponse.resObject!.prDesignation!.prDesigName
                //         .toString() ?? "");
                await prefHandler.setLogIn(true);
                // Get.toNamed(Routes.HOME);
                Get.toNamed(Routes.START);
                // }
              } catch (e) {
                RSLTSAM.showSnack(message: e.toString(), title: 'Alert!!');
              }
            } else {
              RSLTSAM.showSnack(
                message: apiResponse.errorCause,
                title: 'Alert!!',
              );
            }
            rsState.value = RSstate.LOADED;
          },
          onError: (error) {
            rsState.value = RSstate.FAILED;
            RSLTSAM.showSnack(message: error.toString(), title: 'Alert!!');
            update();
          },
        );
      } else {
        RSLTSAM.showSnack(
          message: RSMessage.getNoInternetMsg,
          title: 'Alert!!',
        );
        rsState.value = RSstate.FAILED;
      }
    } catch (e) {
      // CustomToast.errorToast("Error", "Error because : ${e.toString()}");
    }
  }

  List<FocusNode> focusNodes = List.generate(
    4,
    (index) => FocusNode(),
  ).obs; // Adjust to 4 fields
  List<TextEditingController> textControllers = List.generate(
    4,
    (index) => TextEditingController(),
  ).obs; // Adjust to 4 controllers

  var remainingTime = 60.obs; // Set the initial time in seconds
  Timer? timer;

  @override
  void onInit() {
    super.onInit();
    startTimer();
  }

  RxString timmer = "00:00".obs;

  void startTimer() {
    isButtonEnabled.value = false;
    remainingTime.value = 60;
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingTime.value > 0) {
        remainingTime.value--;
      } else {
        timer.cancel();
        isButtonEnabled.value = true;
      }

      int minutes = remainingTime.value ~/ 60;
      int seconds = remainingTime.value % 60;

      timmer.value =
          "${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}";
      changeStatus();
      rsState.value = RSstate.LOADED;
    });
  }

  void resetTimer() {
    timer?.cancel();
    startTimer();
  }

  @override
  void onClose() {
    for (var node in focusNodes) {
      node.dispose();
    }
    for (var controller in textControllers) {
      controller.dispose();
    }
    timer?.cancel();
    super.onClose();
  }

  // Function to handle focus change
  void moveToNextField(String value, int index) {
    if (value.isNotEmpty) {
      if (index < focusNodes.length - 1) {
        focusNodes[index + 1].requestFocus();
      } else {
        focusNodes[index].unfocus();
      }
    }
  }

  void moveToPreviousField(int index, String value) {
    if (value.isEmpty) {
      if (index > 0) {
        textControllers[index - 1]
            .clear(); // Clear the previous field's content
        focusNodes[index - 1]
            .requestFocus(); // Move focus to the previous field
      }
    }
  }
}
