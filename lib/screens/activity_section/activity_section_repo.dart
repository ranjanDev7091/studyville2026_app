import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../model/response.dart';
import 'activity_section_model.dart';

class ActivityRepo {
  BookActivityModel activityData = BookActivityModel();
  //List<ActivityModel> activity = List.empty(growable: true);

  Future<void> getActivityData({
    BookActivityModel? activityModel,
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(url: RSUrls.bookActivityData, data: reqData).postRequest(
        beforeSend: () => {if (beforeSend != null) beforeSend()},
        onSuccess: (data) {
          if (data["STATUS"] == "SUCCESS") {
            activityData = BookActivityModel.fromJson(data);
          }

          onSuccess(ApiResponse(
              isSuccess: (data["STATUS"] == "SUCCESS"),
              errorCause: data['MESSAGE'] ?? "",
              resObject: activityData));
        },
        onError: onError);
  }
}

class AddBookmarkRepo {
  Future<void> callBookmarkApi({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(url: RSUrls.addBookmark, data: reqData, isStandredData: false)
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
