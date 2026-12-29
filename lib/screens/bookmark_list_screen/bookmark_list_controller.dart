
import 'package:get/get.dart';

import '../../db/cache/preference_handler.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../activity_section/activity_section_repo.dart';
import 'bookmark_list_model.dart';
import 'bookmark_list_repo.dart';

class BookmarkListController extends GetxController{
  RxBool isLoading = false.obs;
  RxBool isBookmarked = false.obs;
  BookmarkListModel bookmarkListModel = BookmarkListModel();


  Future<void> fetchBookmarkList() async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();

    BookmarkListRepo().getBookmarkListData(
        reqData: {
          "PR_TOKEN": token,
        },
        beforeSend: () {},
        onSuccess: (posts) {
          if (posts.isSuccess) {
            isLoading.value = false;
            bookmarkListModel = posts.resObject!;
          } else {
            isLoading.value = false;
           RSLTSAM.showSnack(message:posts.errorCause);

          }
        },
        onError: (error) {
          RSLTSAM.showSnack(message:error.toString());
          isLoading.value = false;
        }
    );
  }

  Future<void> updateBookmark(int activity) async {
    isLoading.value = true;
    String? token = await prefHandler.getUserToken();
    try {
      AddBookmarkRepo().callBookmarkApi(
          reqData: {
            "PR_TOKEN": token,
            "PR_ACTIVITY_ID": activity
          },
          beforeSend: () {},
          onSuccess: (data) {
            if(data.isSuccess){
              fetchBookmarkList();
            }
          },
          onError: (error) => {});
    } catch (e) {}
  }




}