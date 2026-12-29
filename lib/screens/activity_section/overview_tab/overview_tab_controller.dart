import 'package:get/get.dart';
import '../../../db/cache/preference_handler.dart';
import '../../../utils/rs_l_t_s_am.dart';
import '../activity_section_model.dart';
import '../activity_section_repo.dart';

class OverviewTabController extends GetxController{
  RxBool isLoading = false.obs;
  RxBool isBookmarked = false.obs;
  String? idValue;
  //Rx<BookActivityModel?> bookActivityModel = BookActivityModel().obs;
  BookActivityModel bookActivityModel = BookActivityModel();

  final RxList<Map<String, dynamic>> content = [
    {
      'image1': "assets/images/bookpage2.jpg",
      'image2': "assets/images/bookpage1.jpg",
      'text': 'Letter Identification\n'
    },
    {
      'image1': "assets/images/bookpage2.jpg",
      'image2': "assets/images/bookpage1.jpg",
      'text': " Story Time- The Fox and  The Crow"
    },
    {
      'image1': "assets/images/bookpage2.jpg",
      'image2': "assets/images/bookpage1.jpg",
      'text': 'Letter Identification\n'
    },
    {
      'image1': "assets/images/bookpage2.jpg",
      'image2': "assets/images/bookpage1.jpg",
      'text': " Story Time- The Fox and  The Crow"
    },
  ].obs; // .obs makes the list observable


  Future<void> fetchBookData(int id) async {
    isLoading.value = true;
    var token = await prefHandler.getUserToken();

    ActivityRepo().getActivityData(
      reqData: {
        "PR_TOKEN": token,
        "PR_BOOK_ID": id
      },
      beforeSend: () {},
    onSuccess: (posts) {
      if (posts.isSuccess) {
        isLoading.value = false;
        bookActivityModel = posts.resObject!;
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
            if(data.errorCause == "This activity has been successfully bookmarked !!"){
              isBookmarked.value = true;
              isLoading.value = false;
            }
            else{
              isBookmarked.value = false;
              isLoading.value = false;
            }
          },
          onError: (error) => {});
    } catch (e) {}
  }

  void onInit(){
    super.onInit();
    Get.arguments;

    // fetchBookData(int.parse(Get.arguments));
  }

}