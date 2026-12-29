

import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../model/response.dart';
import 'bookmark_list_model.dart';

class BookmarkListRepo {
  BookmarkListModel bookmarkListData = BookmarkListModel();

  Future<void> getBookmarkListData({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(url: RSUrls.bookmarkList, data: reqData).postRequest(
        beforeSend: () => {if (beforeSend != null) beforeSend()},
        onSuccess: (data) {
          if (data["STATUS"] == "SUCCESS") {
            bookmarkListData = BookmarkListModel.fromJson(data);
          }

          onSuccess(ApiResponse(
              isSuccess: (data["STATUS"] == "SUCCESS"),
              errorCause: data['MESSAGE'] ?? "",
              resObject: bookmarkListData));
        },
        onError: onError);
  }
}

