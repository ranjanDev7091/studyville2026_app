import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../constant/rs_u.dart';
import '../../activity_section_model.dart';
import 'letter_id_controller.dart';

class LetterIdView extends GetView<LetterIdController> {
  final PrActivity prActivities;

  @override
  final controller = Get.put(LetterIdController());

  LetterIdView({super.key, required this.prActivities});

  @override
  Widget build(BuildContext context) {
    //Ensures that state updates happen only after the widget has been fully built.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.count.value = 0;
      controller.prPages.value = prActivities.prPages!;
      controller.initializePages(prActivities.prPages!);
    });

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffD69A1E),
        leading: IconButton(
          icon: const Icon(Icons.close, color: Colors.white),
          onPressed: () {
            Get.back();
          },
        ),
        title: Text(
          prActivities.prTopicName!,
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.only(left: 8, right: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(
              height: 40,
            ),
            Obx(() =>
              Steps(
                stepCount: controller.count.value,
                child: Column(
                  children: [
                    SizedBox(height: 40),
                    if (prActivities.prPages![controller.count.value].prPageUrl !=
                        null)
                      CachedNetworkImage(
                          imageUrl: RSUrls.cbtBaseUrl(prActivities.prPages![controller.count.value].prPageUrl!),
                          placeholder: (context, url) => Container(height: 450 ,color: Colors.white, child: const Center(child: CircularProgressIndicator())),
                          errorWidget: (context, url, error) => const Center(
                              child: Icon(Icons.error, color: Colors.red)
                          ),
                          fit: BoxFit.cover
                      )
                    else
                      const SizedBox(),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
      bottomNavigationBar: Container(
        width: 500,
        height: 70,
        decoration: BoxDecoration(
            color: const Color(0xffF5E6C7),
            borderRadius: BorderRadius.circular(35)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    //backgroundColor: Colors.grey.withOpacity(0.5),
                    backgroundColor: controller.getPreviousButtonColor(),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    )),
                onPressed: () {
                  controller.previous();
                },
                child: const Row(
                  children: [
                    Icon(
                      Icons.arrow_back,
                      size: 15,
                      color: Colors.black,
                    ),
                    SizedBox(
                      width: 10,
                    ),
                    Text(
                      'Prev',
                      style: TextStyle(color: Colors.black),
                    ),
                  ],
                ),
              ),
              Obx(() => Stack(children: [
                  SizedBox(
                    height: 45,
                    width: 45,
                    child: CircularProgressIndicator(
                        backgroundColor: Colors.white,
                        color: const Color(0xffD69A1E),
                        value: (controller.count.value + 1) / prActivities.prPages!.length,
                      ),
                  ),
                  Positioned(
                    top: 12,
                    left: 6,
                    child: Text(
                        '${controller.count.value + 1} / ${ prActivities.prPages!.length}',
                      ),

                  )
                ]),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffD69A1E),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                onPressed: () {
                  //Get.to(CompletedActivityView());
                  //controller.next(activityId);
                  controller.next(prActivities);
                },
                child: const Row(
                  children: [
                    Text('Next', style: TextStyle(color: Colors.black)),
                    SizedBox(
                      width: 10,
                    ),
                    Icon(
                      Icons.arrow_forward,
                      size: 15,
                      color: Colors.black,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


}


class Steps extends StatelessWidget {
  int stepCount;
  Widget child;
  Steps({super.key, required this.stepCount, required this.child});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 558, width: 350,
          margin: const EdgeInsets.only(
              top: 20, left: 12), // Adjust position for "Step 1"
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xffF5E6C7),
            borderRadius: BorderRadius.circular(26),
            //boxShadow: [BoxShadow(color: Colors.orange.shade300, spreadRadius: 2, blurRadius: 5, ), ]
          ),
          child: child
        ),
        Positioned(
          left: 38,
          top: 13,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            decoration: const BoxDecoration(
              color: Color(0xffD69A1E),
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(10),
                  bottomRight: Radius.circular(10)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black,
                  offset: Offset(4, 0),
                ),
              ],
            ),
            child: Text(
              'Step ${stepCount + 1}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }
}
