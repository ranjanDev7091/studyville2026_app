


import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../model/response.dart';
import '../../utils/rs_l_t_s_am.dart';
import 'flash_card_list_model.dart';
import 'flash_model.dart';

class FlashNewsRepo {
  List<FlashNewsModel> flashNews = List.empty(growable: true);
  List<FlashCardGridModel> flashCardGrid = List.empty(growable: true);

  Future<void> getFlashNews({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<List<FlashNewsModel>> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        // if (data["STATUS"] == "SUCCESS") {
        try {
          if (data['DATA'].length > 0) {
            data['DATA'].forEach((v) {
              flashNews.add(FlashNewsModel.fromJson(v));
            });
          } else {
            flashNews = [];
          }
        } catch (e) {
          RSLTSAM.reosparkLog(e.toString());
          // cbtCommonList = [];
        }
        onSuccess(ApiResponse(
            isSuccess: (data["DATA"].length > 0),
            errorCause: data["MESSAGE"] ?? "",
            resObject: flashNews));
      },
      onError: (error) => {onError(error)},
    );
  }



  Future<void> getFlashCardGrid({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<List<FlashCardGridModel>> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          if (data['DATA'].length > 0) {
            data['DATA'].forEach((v) {
              flashCardGrid.add(FlashCardGridModel.fromJson(v));
            });
          } else {
            flashCardGrid = [];
          }
        } catch (e) {
          RSLTSAM.reosparkLog(e.toString());
          // cbtCommonList = [];
        }
        onSuccess(ApiResponse(
            isSuccess: (data["DATA"].length > 0),
            errorCause: data["MESSAGE"] ?? "",
            resObject: flashCardGrid));
      },
      onError: (error) => {onError(error)},
    );
  }
}
