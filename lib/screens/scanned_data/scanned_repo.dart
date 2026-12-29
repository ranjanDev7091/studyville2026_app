

import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../model/response.dart';
import '../../model/rs_books_model.dart';
import '../../utils/rs_l_t_s_am.dart';

class ScannedRepo {
  List<BooksData> watchList = List.empty(growable: true);

  Future<void> getWatchList({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<List<BooksData>> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    watchList.clear();
    CbtRequest(url: url, data: data,isStandredData: true).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        // if (data["STATUS"] == "SUCCESS") {
        try {
          if (data['DATA'].length > 0) {
            data['DATA'].forEach((v) {
              watchList.add(BooksData.fromJson(v));
            });
          } else {
            watchList = [];
          }
        } catch (e) {
          RSLTSAM.reosparkLog(e.toString());
          // cbtCommonList = [];
        }
        onSuccess(ApiResponse(
            isSuccess: (data["DATA"].length > 0),
            errorCause: data["MESSAGE"] ?? "",
            resObject: watchList));
      },
      onError: (error) => {onError(error)},
    );
  }
}
