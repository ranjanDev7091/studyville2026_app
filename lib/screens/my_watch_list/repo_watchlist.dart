

import 'package:studyville/screens/my_watch_list/watch_list_model.dart';

import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../model/response.dart';
import '../../utils/rs_l_t_s_am.dart';

class WatchListRepo {
  List<WatchListModel> watchList = List.empty(growable: true);

  Future<void> getWatchList({
    required Map<String, dynamic> data,
    required String urlStr,
    required Function() beforeSend,
    required Function(ApiResponse<List<WatchListModel>> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    watchList.clear();
    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          if (data['DATA'].length > 0) {
            data['DATA'].forEach((v) {
              watchList.add(WatchListModel.fromJson(v));
            });
          } else {
            watchList = [];
          }
        } catch (e) {
          RSLTSAM.reosparkLog(e.toString());

        }
        onSuccess(ApiResponse(
            isSuccess: (data["STATUS"]=="SUCCESS"),
            errorCause: data["MESSAGE"] ?? "",
            resObject: watchList));
      },
      onError: (error) => {onError(error)},
    );
  }
}
