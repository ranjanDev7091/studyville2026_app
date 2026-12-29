import 'package:studyville/rs_repo/rs_repo_list.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../model/img_pickholder.dart';
import '../home/recent_model.dart';

class ProfileController extends GetxController {
  // Rx<UserProfileModel> userProfiele = UserProfileModel().obs;
  Rx<UserProfileGet> userProfiele = UserProfileGet().obs;
  RxBool isLoading = false.obs;

  TextEditingController nameC = TextEditingController();
  TextEditingController mobileC = TextEditingController();
  TextEditingController emailC = TextEditingController();
  TextEditingController addressC = TextEditingController();
  TextEditingController stateC = TextEditingController();
  TextEditingController piccoeC = TextEditingController();
  TextEditingController schoolC = TextEditingController();
  TextEditingController classC = TextEditingController();

  Rx<ImgPickHolder> imagePicker = ImgPickHolder("",
          imgWebUrl: "", fileName: "", imgFile: null, isUploaded: true)
      .obs;

  @override
  void onReady() async {
    await getUserProfile();
    super.onReady();
  }

  Future<void> getUserProfile() async {
    isLoading.value = true;
    RSRepo().getUserProfile(
        beforeSend: () {},
        onSuccess: (data) {
          isLoading.value = false;
          userProfiele.value = data.resObject!;
          nameC.text = userProfiele.value.prName!;
          mobileC.text = userProfiele.value.prPhone!;
          emailC.text = userProfiele.value.prEmail!;
          addressC.text = userProfiele.value.prAddress!;
          stateC.text = userProfiele.value.prState!;
          piccoeC.text = userProfiele.value.prPincode!;
          imagePicker.value.imgWebUrl = userProfiele.value.prProfilePic!;
          // schoolC.text = userProfiele.value.prAboutMe!.isNotEmpty
          //     ? userProfiele.value.prSchool!.prName!
          //     : userProfiele.value.prAboutMe!.split("^")[0];
          classC.text = userProfiele.value.prAboutMe!;
        },
        onError: (error) {
          isLoading.value = false;
        });
  }

  Future<void> updateProfile() async {
    isLoading.value = true;
    RSRepo().updateUserProfile(
        name: nameC.text,
        pincode: piccoeC.text,
        school: schoolC.text,
        email: emailC.text,
        state: stateC.text,
        classStr: classC.text,
        address: addressC.text,
        image: imagePicker.value.imgWebUrl,
        dob: "",
        beforeSend: () {},
        onSuccess: (data) {
          getUserProfile();
          isLoading.value = false;
        },
        onError: (error) {
          isLoading.value = false;
        });
  }

  void updateImg(ImgPickHolder img) {
    imagePicker.value = img;
  }
}
