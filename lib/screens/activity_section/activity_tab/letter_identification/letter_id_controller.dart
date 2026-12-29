import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constant/rs_u.dart';
import '../../activity_section_model.dart';
import '../completed_activity/completed_activity_view.dart';
import 'letter_id_model.dart';

class LetterIdController extends GetxController {
  RxInt count = 0.obs; //here RxInt is a class
  RxBool isLoading = false.obs;
  List<Widget> stepsChild = [];

  // RxList<PrActivity> prActivities = <PrActivity>[].obs;
   RxList<PrPage> prPages = <PrPage>[].obs;


  // Rx<LetterIdImages> letterIdImages = LetterIdImages(images: []).obs;

  // Dummy JSON string
  // final String dummyJson = '''
  // {
  //   "IMAGES": [
  //     { "PR_IMG": "assets/images/dummy_image1.jpg" },
  //     { "PR_IMG": "assets/images/dummy_image2.jpg" },
  //     { "PR_IMG": "assets/images/dummy_image3.jpg" },
  //     { "PR_IMG": "assets/images/dummy_image1.jpg" },
  //     { "PR_IMG": "assets/images/dummy_image2.jpg" },
  //     { "PR_IMG": "assets/images/dummy_image3.jpg" }
  //   ]
  // }
  // ''';

  @override
  void onInit() {
    super.onInit();

    // // Parse dummy JSON and update the model
    // letterIdImages.value = LetterIdImages.fromJson(json.decode(dummyJson));

    //stepsChild = [step1(), step2(), step3()];
    // Dynamically generate the steps based on the number of images
    // if (letterIdImages.value.images != null) {
    //   stepsChild = List<Widget>.generate(
    //     letterIdImages.value.images!.length,
    //         (index) => stepWidget(index),
    //   );
    // }

    if (prPages.isNotEmpty) {
      updateSteps();
    }


    // if (prPages.isNotEmpty) {
    //   stepsChild = List<Widget>.generate(
    //     prPages.length,
    //         (index) => stepWidget(index),
    //   );
    // }

    //
    // if (prPages.prPageUrl != null) {
    //   stepsChild = List<Widget>.generate(
    //     // letterIdImages.value.images!.length,
    //     prPages.prPageUrl.length,
    //         (index) => stepWidget(index),
    //   );
    // }
  }

  void updateSteps() {
    stepsChild = List<Widget>.generate(
      prPages.length,
          (index) => stepWidget(index),
    );
  }

  void next(PrActivity prActivities) {
    if (count.value < prPages.length - 1) {
      count.value++;
    } else {
      Get.to(CompletedActivityView(prActivities: prActivities));
    }
  }

  void previous() {
    if (count.value > 0) {
      count.value--;
    }
  }

  Color getPreviousButtonColor() {
    return count.value > 0 ? const Color(0xffD69A1E) : const Color(0xffEED39D);
  }

  Widget stepWidget(int index) {
      final pageUrl = prPages[index].prPageUrl;

      return Column(
        children: [
          SizedBox(height: 40),
          // if (prPages.prPageUrl != null &&
          //     prPages.prPageUrl.length > index)
          if (pageUrl != null)
            Image.network(
              //ApiUrls.baseUrlImage(prPages[index].prPageUrl),
              RSUrls.cbtBaseUrl(pageUrl),
              fit: BoxFit.cover,
            )
          else
            const SizedBox(),
        ],
      );
  }

  void initializePages(List<PrPage> pages) {
    prPages.value = pages;
    updateSteps();
  }


  // Widget stepWidget(int index) {
  //   return Obx(() {
  //
  //     return Column(
  //       children: [
  //         const SizedBox(height: 40),
  //         // if (letterIdImages.value.images != null &&
  //         //     letterIdImages.value.images!.length > index)
  //         //   Image.asset(
  //         //     letterIdImages.value.images![index].prImg!,
  //         //     fit: BoxFit.cover,
  //         //   )
  //         if (letterIdImages.value.images != null &&
  //             letterIdImages.value.images!.length > index)
  //           Image.asset(
  //             letterIdImages.value.images![index].prImg!,
  //             fit: BoxFit.cover,
  //           )
  //         else
  //           const SizedBox(),
  //       ],
  //     );
  //   });
  // }
}
