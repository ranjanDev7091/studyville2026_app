import '../../../../cbt_api/cbt_api.dart';
import '../../../../constant/rs_u.dart';
import '../../../../model/response.dart';

class ActivityFeedbackRepo {
  Future<void> callActivityFeedbackApi ({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(url: RSUrls.addActivityFeedback, data: reqData, isStandredData: false)
        .postRequest(
        beforeSend: () => {beforeSend()},
        onSuccess: (data) {
          onSuccess(ApiResponse(
              isSuccess: (data["STATUS"] == "SUCCESS"),
              errorCause: data['MESSAGE'] ?? ""));
        },
        onError: onError);
  }
}

class GetActivityLinkRepo {

  Future<void> callActivityLinkApi ({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(url: RSUrls.getActivityLink, data: reqData, isStandredData: false)
        .postRequest(
        beforeSend: () => {beforeSend()},
        onSuccess: (data) {
          onSuccess(ApiResponse(
              isSuccess: (data["STATUS"] == "SUCCESS"),
              errorCause: data['MESSAGE'] ?? "",
              resObject: data['DATA']['PR_SHAREABLE_LINK']),
          );
        },
        onError: onError);
  }


  Future<void> callSendActivityLinkApi ({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(url: RSUrls.sendActivityLink, data: reqData, isStandredData: false)
        .postRequest(
        beforeSend: () => {beforeSend()},
        onSuccess: (data) {
          onSuccess(ApiResponse(
              isSuccess: (data["STATUS"] == "SUCCESS"),
              errorCause: data['MESSAGE'] ?? "",
              resObject: data['DATA']['PR_MESSAGE']),
          );
        },
        onError: onError);
  }

}
