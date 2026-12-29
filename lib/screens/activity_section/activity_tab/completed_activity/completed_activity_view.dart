import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../../../constant/rs_u.dart';
import '../../activity_section_model.dart';
import '../../overview_tab/overview_tab_view.dart';
import 'completed_activity_controller.dart';

class CompletedActivityView extends StatelessWidget {
  final PrActivity prActivities;

  CompletedActivityController controller =
      Get.put(CompletedActivityController());

  CompletedActivityView({super.key, required this.prActivities});

  @override
  Widget build(BuildContext context) {
    //controller.addPhoneNumberField();

    return Scaffold(
        //backgroundColor: Colors.yellow.shade200,
        body: Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
            ),
            child: SingleChildScrollView(
              child: Column(children: [
                const SizedBox(
                  height: 80,
                ),
                const Text(
                  "Story Time—The Thirsty Crow",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 70),
                Container(
                  decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xffF5E6C7), // Upper half
                          Colors.white, // Bottom half
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        stops: [0.5, 0.5], // Creates a sharp division at 50%
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xffD69A1E),
                          spreadRadius: 2,
                          blurRadius: 5,
                        ),
                      ]),
                  padding: const EdgeInsets.symmetric(
                    vertical: 35,
                    horizontal: 16,
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: Color(0xffD69A1E),
                        size: 130,
                      ),
                      const Text(
                        "Hooray!",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "You have completed this activity.",
                        style: TextStyle(
                          color: Colors.black.withOpacity(0.5),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 30),
                      const Text(
                        "Rate this activity",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildRatingButton(
                              "Good", "assets/images/good_emoji.jpg"),
                          _buildRatingButton(
                              "Very Good", "assets/images/very_good_emoji.jpg"),
                          _buildRatingButton(
                              "Suggest", "assets/images/suggest_emoji.png"),
                        ],
                      ),
                      const SizedBox(height: 15),
                      ElevatedButton.icon(
                        onPressed: () {
                          controller.getShareActivityLink(prActivities.prActivityId!);
                          showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return Dialog(
                                    backgroundColor: const Color(0xffF5E6C7),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Container(
                                      height: MediaQuery.of(context).size.height *
                                          0.8,
                                      padding: const EdgeInsets.all(12),
                                      child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(children: [
                                              Spacer(),
                                              Text("Sharing Activity",
                                                  style: TextStyle(
                                                      color: Color(0xff8F650F),
                                                      fontWeight:
                                                          FontWeight.w900,
                                                      fontSize: 22)),
                                              Spacer(),
                                              GestureDetector(
                                                onTap: () {
                                                  Get.back();
                                                },
                                                child: const CircleAvatar(
                                                    backgroundColor:
                                                        Color(0xff8F650F),
                                                    radius: 15,
                                                    child: Icon(
                                                      Icons.close,
                                                      color: Color(0xffF5E6C7),
                                                      size: 20,
                                                    )),
                                              )
                                            ]),
                                            const SizedBox(height: 16),
                                            Text("Remarks",
                                                style: TextStyle(
                                                    color: Color(0xff8F650F),
                                                    fontWeight: FontWeight.w700,
                                                    fontSize: 18)),
                                            const SizedBox(height: 4),
                                            remark_widget(),
                                            const SizedBox(height: 16),
                                            Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                              Obx(() => Flexible(child: Text(RSUrls.cbtBaseUrl(controller.link.value), style: TextStyle(color: Color(0xff8C8C8C), fontWeight: FontWeight.w600, fontSize: 12),overflow: TextOverflow.ellipsis,))),
                                              GestureDetector(
                                                  onTap: () {
                                                    Clipboard.setData(ClipboardData(text: RSUrls.cbtBaseUrl(controller.link.value)));
                                                    ScaffoldMessenger.of(context).showSnackBar(
                                                      SnackBar(
                                                        content: Text('URL copied to clipboard!', style: TextStyle(color: Colors.black.withOpacity(0.5), fontWeight: FontWeight.w700)),
                                                        backgroundColor: Color(0xffF5E6C7)
                                                      ),
                                                    );
                                                  },
                                                  child: CircleAvatar(backgroundColor: Color(0xffD69A1E),child: Icon(Icons.copy, size: 20, color: Colors.white,)))
                                            ]),
                                            const SizedBox(height: 16),
                                            Expanded(flex: 4,
                                              child: Obx(() =>
                                                SingleChildScrollView(
                                                  child: Column(
                                                    children: List.generate(
                                                      controller.phoneNumberController.value.length,
                                                          (index) => phone_number_widget(index),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                            Spacer(),
                                            send_button(),
                                          ]),
                                    ));
                              });
              
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffD69A1E),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 14,
                          ),
                        ),
                        icon: GestureDetector(
                          child: const Icon(
                            Icons.share_outlined,
                            color: Colors.white,
                            size: 18,
                          ),
                        ),
                        label: const Text(
                          "Share Activity",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                      const SizedBox(height: 15),
                      Text("Share your child's work with friends and family",
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.black.withOpacity(0.6))),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                InkWell(
                    onTap: () {
                      Get.back();
                      Get.back();
                      Get.back();
                    },
                    //onTap: (){Get.to(OverviewTabView());},
                    child: CircleAvatar(
                      backgroundColor: Color(0xffD69A1E),
                      radius: 30,
                      child: Icon(Icons.close, size: 30, color: Colors.white),
                    ))
              ]),
            )));
  }

  Widget _buildRatingButton(String label, String iconPath) {
    return GestureDetector(
      //onTap: () => controller.selectRating(label),
      onTap: () => controller.updateActivityFeedback(prActivities.prActivityId!, label),
      child: Obx(() {
        final isSelected = controller.selectedRating.value == label;
        return Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              height: isSelected ? 80 : 60,
              width: isSelected ? 80 : 60,
              child: Image.asset(iconPath),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget remark_widget() {
    return TextField(
      controller: controller.remarkController,
      decoration: InputDecoration(
        //hintText: 'Remark',
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              const BorderSide(color: Color(0xffD69A1E)), // Border color
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
              color: Color(0xffD69A1E), width: 2), // Focused border color
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
              color: Color(0xffD69A1E)), // Default border color
        ),
      ),
      maxLines: 4,
      cursorColor: const Color(0xffD69A1E),
      //maxLength: 500,
    );
  }

  Widget phone_number_widget(int index) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xffD69A1E)),
      ),
      child: Row(
        children: [
          const SizedBox(width: 8),
          Text(
            "+91",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(width: 8),
          Container(
              height: 40, width: 1.5, color: Colors.black.withOpacity(0.7)),
          const SizedBox(width: 8),
          Expanded(
            child: TextField(
              //controller: controller.phoneNumberController,
              controller: controller.phoneNumberController.value[index],
              decoration: const InputDecoration(
                hintText: 'Please Enter Mobile Number',
                hintStyle: TextStyle(
                  color: Color(0xff8C8C8C),
                  fontSize: 14,
                ),
                border: InputBorder.none,
              ),
              cursorColor: const Color(0xffD69A1E),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xffD69A1E),
              borderRadius: BorderRadius.only(
                  topRight: Radius.circular(4),
                  bottomRight: Radius.circular(4)),
            ),
            child: IconButton(
              onPressed: () {
                if (index == controller.phoneNumberController.length - 1) {
                  controller.addPhoneNumberField();
                } else {
                  controller.removePhoneNumberField(index);
                }
              },
              //icon: const Icon(Icons.add, color: Colors.white),
              icon: Icon(
                index == controller.phoneNumberController.length - 1
                    ? Icons.add
                    : Icons.clear,
                color: Colors.white,
              ),
              padding: const EdgeInsets.all(0),
              constraints: const BoxConstraints(),
            ),
          ),
        ],
      ),
    );
  }

  Widget send_button() {
    return ElevatedButton(
      onPressed: () {controller.sendShareActivityLink(prActivities.prActivityId!);},
      child: Row(
        children: [
          const Text(
            'Send',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          SizedBox(width: 5),
          Icon(Icons.arrow_forward, size: 20)
        ],
      ),
      style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xffD69A1E),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 110, vertical: 10),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
    );
  }
}
