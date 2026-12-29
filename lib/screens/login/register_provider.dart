

import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../model/response.dart';
import '../../model/user_model.dart';
import '../../utils/rs_l_t_s_am.dart';

class RegisterProvider {
  UserModel? userDataResponse;

  void registerUser({
    required UserModel userModel,
    required Function() beforeSend,
    required Function(ApiResponse<UserModel> userModel) onSuccess,
    required Function(dynamic error) onError,
  }) {
    Map<String, dynamic> param = {
      "PR_NAME": userModel.prName ?? "",
      "PR_EMAIL": userModel.prEmail ?? "",
      "PR_PASSWORD": userModel.prPassword ?? "",
      "PR_SCHOOL": 1, //userModel.pin,
      "PR_PHONE": userModel.prPhone, //userModel.pin,
      "PR_DEPARTMENT": "1",
      "PR_DESIGNATION": "4",
      "PR_TOKEN": userModel.prToken,
    };

    CbtRequest(url: RSUrls.register, data: param, isStandredData: false)
        .postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          try {
            userDataResponse = UserModel.fromJson(data["DATA"]);
          } catch (e) {
            RSLTSAM.reosparkLog("employee parsing error...$e");
          }
        }
        onSuccess(ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"],
            resObject: userDataResponse));
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> loginUser({
    required String mobileType,
    required UserModel userModel,
    required Function() beforeSend,
    required Function(ApiResponse<UserModel> userModel) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    Map<String, dynamic> param = {
      "PR_PHONE_NO": userModel.prPhone ?? "",
      // "PR_PASSWORD": userModel.prPassword ?? "",
      // "PR_TYPE": mobileType,
      "PR_TOKEN": userModel.prToken,
    };

    CbtRequest(url: RSUrls.sendOtp, data: param, isStandredData: false)
        .postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        if (data["STATUS"] == "SUCCESS") {
          try {
            userDataResponse = UserModel.fromJson(data["DATA"]);
          } catch (e) {
            RSLTSAM.reosparkLog("employee parsing error...$e");
          }
        }
        onSuccess(ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"],
            resObject: userDataResponse));
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> verifiedOtp({
    required String mobileType,
    required UserModel userModel,
    required Function() beforeSend,
    required Function(ApiResponse<UserModel> userModel)
    onSuccess,
    required Function(dynamic error) onError,
  }) async {
    Map<String, dynamic> param = {
      "PR_PHONE_NO": userModel.prPhone ?? "",
      "PR_OTP": int.parse(userModel.prPassword!),
      "PR_TOKEN": userModel.prToken,
    };

    CbtRequest(url: RSUrls.verifyOtp, data: param, isStandredData: false)
        .postRequest(
      beforeSend: () => {beforeSend()},
      // onSuccess: (data) {
      //   if (data["STATUS"] == "SUCCESS") {
      //     try {
      //       userDataResponse = UserModel.fromJson(data["DATA"]);
      //     } catch (e) {
      //       RSLTSAM.reosparkLog("employee parsing error...$e");
      //     }
      //   }
      //   onSuccess(ApiResponse(
      //       isSuccess: (data["STATUS"] == "SUCCESS"),
      //       errorCause: data["MESSAGE"],
      //       resObject: userDataResponse));
      // },

      onSuccess: (data) {

        print("OTP VERIFY RESPONSE");
        print(data);

        if (data["STATUS"] == "SUCCESS") {
          try {
            userDataResponse =
                UserModel.fromJson(data["DATA"]);

            print(
                "PARSED TOKEN => ${userDataResponse?.prToken}");
          }
          catch (e) {
            print(e);
          }
        }

        onSuccess(
          ApiResponse(
            isSuccess: data["STATUS"] == "SUCCESS",
            errorCause: data["MESSAGE"],
            resObject: userDataResponse,
          ),
        );
      },
      onError: (error) => {onError(error)},
    );
  }
}
