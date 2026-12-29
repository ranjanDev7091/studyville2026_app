import 'package:studyville/screens/profile_screen/profile_controller.dart';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:studyville/widget/styles/rs_style.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../constant/rs_c.dart';
import '../../constant/rs_u.dart';
import '../../utils/rs_m.dart';
import '../../widget/cbt_Image_picker.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ProfileController());
    return const MoreScreenState();
  }
}

class MoreScreenState extends GetView<ProfileController> {
  const MoreScreenState({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => controller.isLoading.value
          ? const Center(
              child: SizedBox(
                width: 30,
                height: 30,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            )
          : Scaffold(
              backgroundColor: RSColor.light,
              body: SingleChildScrollView(
                child: Container(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 16),
                      image_wid(),
                      const SizedBox(height: 16),
                      name_widget(),
                      number_widget(),
                      email_widget(),
                      address_widget(),
                      state_widget(),
                      pincode_widget(),
                      class_widget(),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 40,
                        width: 120,
                        child: ElevatedButton(
                          style: RSStyle.raisedButtonStyle(RSColor.dark),
                          onPressed: () => controller.updateProfile(),
                          child: RSText("Update", mBold: true, mSize: 18),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  Widget image_wid() {
    return SizedBox(
      width: 100,
      height: 100,
      child: ClipRRect(
        child: CBOImagePicker(
          height: 100,
          isServerUpload: true,
          width: 100,
          title: "",
          uploadUrl: RSUrls.cbtBaseUrl("master-api/any-file-upload"),
          alreadyUploadedUrl: controller.imagePicker.value.imgWebUrl.isEmpty
              ? RSUrls.cbtBaseUrl("media/default-img.png")
              : controller.imagePicker.value.imgWebUrl,
          imgPathCallBack: (img) {
            controller.updateImg(img);
          },
          isGallery: true,
        ),
      ),
    );
  }

  Widget name_widget() {
    return Container(
      margin: const EdgeInsets.all(8),
      child: RSIText(
        hintText: "Name",
        valueText: controller.nameC.text,
        controller: controller.nameC,
        borderRadius: 5,
        keyboardType: TextInputType.text,
        autofocus: false,
        inputFormatters: [LengthLimitingTextInputFormatter(100)],
        prefixIcon: Icon(Icons.person, color: RSColor.medieum),
      ),
    );
  }

  Widget number_widget() {
    return Container(
      margin: const EdgeInsets.all(8),
      child: RSIText(
        hintText: "Mobile Number",
        valueText: controller.mobileC.text,
        controller: controller.mobileC,
        enabled: false,
        borderRadius: 5,
        keyboardType: TextInputType.number,
        autofocus: false,
        inputFormatters: [LengthLimitingTextInputFormatter(10)],
        prefixIcon: Icon(Icons.phone, color: RSColor.medieum),
      ),
    );
  }

  Widget email_widget() {
    return Container(
      margin: const EdgeInsets.all(8),
      child: RSIText(
        hintText: "Email",
        valueText: controller.emailC.text,
        controller: controller.emailC,
        borderRadius: 5,
        keyboardType: TextInputType.text,
        autofocus: false,
        inputFormatters: [LengthLimitingTextInputFormatter(100)],
        prefixIcon: Icon(Icons.email_outlined, color: RSColor.medieum),
      ),
    );
  }

  Widget address_widget() {
    return Container(
      margin: const EdgeInsets.all(8),
      child: RSIText(
        hintText: "Address",
        valueText: controller.addressC.text,
        controller: controller.addressC,
        borderRadius: 5,
        keyboardType: TextInputType.text,
        autofocus: false,
        inputFormatters: [LengthLimitingTextInputFormatter(100)],
        prefixIcon: Icon(Icons.location_pin, color: RSColor.medieum),
      ),
    );
  }

  Widget state_widget() {
    return Container(
      margin: const EdgeInsets.all(8),
      child: RSIText(
        hintText: "State",
        valueText: controller.stateC.text,
        controller: controller.stateC,
        borderRadius: 5,
        keyboardType: TextInputType.text,
        autofocus: false,
        inputFormatters: [LengthLimitingTextInputFormatter(100)],
        prefixIcon: Icon(Icons.location_pin, color: RSColor.medieum),
      ),
    );
  }

  Widget pincode_widget() {
    return Container(
      margin: const EdgeInsets.all(8),
      child: RSIText(
        hintText: "Pincode",
        valueText: controller.piccoeC.text,
        controller: controller.piccoeC,
        borderRadius: 5,
        keyboardType: TextInputType.text,
        autofocus: false,
        inputFormatters: [LengthLimitingTextInputFormatter(8)],
        prefixIcon: Icon(Icons.location_pin, color: RSColor.medieum),
      ),
    );
  }

  Widget school_widget() {
    return Container(
      margin: const EdgeInsets.all(8),
      child: RSIText(
        hintText: "School",
        valueText: controller.schoolC.text,
        controller: controller.schoolC,
        borderRadius: 5,
        keyboardType: TextInputType.text,
        autofocus: false,
        inputFormatters: [LengthLimitingTextInputFormatter(100)],
        prefixIcon: Icon(Icons.school, color: RSColor.medieum),
      ),
    );
  }

  Widget class_widget() {
    return Container(
      margin: const EdgeInsets.all(8),
      child: RSIText(
        hintText: "Class",
        valueText: controller.classC.text,
        controller: controller.classC,
        borderRadius: 5,
        keyboardType: TextInputType.text,
        autofocus: false,
        inputFormatters: [LengthLimitingTextInputFormatter(100)],
        prefixIcon: Icon(Icons.person, color: RSColor.medieum),
      ),
    );
  }
}
