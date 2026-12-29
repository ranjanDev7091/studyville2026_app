//import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../db/cache/preference_handler.dart';
import 'completed_activity_repo.dart';

class CompletedActivityController extends GetxController {
  RxBool isLoading = false.obs;
  final RxString selectedRating = ''.obs;
  RxString link = ''.obs;
  TextEditingController remarkController = TextEditingController();
  RxList<TextEditingController> phoneNumberController =
      List<TextEditingController>.empty(growable: true).obs;

  @override
  void onInit() {
    super.onInit();
    // Initialize with one phone number field
    addPhoneNumberField();
  }

  void selectRating(String rating) {
    selectedRating.value = rating;
  }

  void addPhoneNumberField() {
    phoneNumberController.add(TextEditingController());
  }

  void removePhoneNumberField(int index) {
    phoneNumberController.removeAt(index);
  }

  Future<void> updateActivityFeedback(int activityId, String feedback) async {
    isLoading.value = true;
    String? token = await prefHandler.getUserToken();
    try {
      ActivityFeedbackRepo().callActivityFeedbackApi(
          reqData: {
            "PR_TOKEN": token,
            "PR_ACTIVITY_ID": activityId,
            "PR_FEEDBACK": feedback
          },
          beforeSend: () {},
          onSuccess: (data) {
            if (data.errorCause == "Feedback has been successfully send !") {
              isLoading.value = false;
            } else {
              isLoading.value = false;
            }
          },
          onError: (error) => {});
    } catch (e) {}
  }

  Future<void> getShareActivityLink(int activityId) async {
    isLoading.value = true;

    String? token = await prefHandler.getUserToken();
    try {
      GetActivityLinkRepo().callActivityLinkApi(
          reqData: {
            "PR_TOKEN": token,
            "PR_ACTIVITY_ID": activityId,
          },
          beforeSend: () {},
          onSuccess: (data) {
            if (data.isSuccess) {
              link.value = data.resObject!;
              isLoading.value = false;
            }
          },
          onError: (error) => {});
    } catch (e) {}
  }

  Future<void> sendShareActivityLink(int activityId) async {
    isLoading.value = true;

    List<String> phoneNumberList = List.empty(growable: true);
    for(int i=0; i<phoneNumberController.value.length; i++){
      phoneNumberList.add(phoneNumberController.value[i].text);
    }

    String? token = await prefHandler.getUserToken();
    try {
      GetActivityLinkRepo().callSendActivityLinkApi(
          reqData: {
            "PR_TOKEN": token,
            "PR_ACTIVITY_ID": activityId,
            "PR_NUMBERS": phoneNumberList,
            "PR_REMARKS": remarkController.text
          },
          beforeSend: () {},
          onSuccess: (data) {
            if (data.isSuccess) {
              link.value = data.resObject!;
              isLoading.value = false;
              Get.dialog(
                AlertDialog(
                  backgroundColor: Color(0xffF5E6C7),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  content: Text("Send successfully!", textAlign: TextAlign.center),
                  actions: [
                    TextButton(
                      style: TextButton.styleFrom(backgroundColor: Color(0xffD69A1E)),
                      onPressed: () {
                        Get.back();
                      },
                      child: Text(
                        'OK',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                barrierDismissible: false,
              );

            }
          },
          onError: (error) => {});
    } catch (e) {}
  }
}
