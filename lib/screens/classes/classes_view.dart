
import 'package:flutter/material.dart';
import 'package:flutter_draggable_gridview/flutter_draggable_gridview.dart';
import 'package:get/get.dart';

import '../../constant/rs_c.dart';
import '../../utils/rs_s_s.dart';
import '../../widget/rs_app_bar.dart';
import '../../widget/rs_l_e_f_sc.dart';
import '../../widget/rs_t_i_b.dart';
import 'classes_controller.dart';
import 'classes_item.dart';

class ClassesView extends StatelessWidget {
  int category_id;

  ClassesView({super.key, this.category_id = 0});

  @override
  Widget build(BuildContext context) {
    Get.put(ClassController());
    return _ClassesView(category_id: category_id);
  }
}

class _ClassesView extends GetView<ClassController> {
  int category_id;

  _ClassesView({required this.category_id});

  @override
  Widget build(BuildContext context) {
    controller.loadClassList(category_id: category_id);
    return Obx(
      () => controller.isLoading.value
          ? Scaffold(
              backgroundColor:RSColor.primary,
              appBar: CbtAppBar(
                title: "Classes",
                onBackData: () {
                  Get.back();
                },
              ),

              body: Container(
                child: Center(
                  child: SizedBox(
                    height: 30,
                    width: 30,
                    child: CircularProgressIndicator(),
                  ),
                ),
              ),
            )
          : Scaffold(
              backgroundColor: RSColor.primary,
              appBar: CbtAppBar(
                title: "Class",
                onBackData: () {
                  Get.back();
                },
              ),
              body: Container(
                child: Column(
                  children: [
                    Expanded(
                      flex: 1,
                      child: controller.classessList.isNotEmpty
                          ? classListStr(true)
                          : EmptyWidget(msg: "No Data Found", retry: () {}),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget classListStr(bool isEdit) {
    List<DraggableGridItem> listOfDraggableGridItem = List.empty(
      growable: true,
    );
    final ScrollController scrollController = ScrollController();
    double savedOffset = 0.0;
    for (int i = 0; i < controller.classessList.value.length; i++) {
      listOfDraggableGridItem.addAll([
        DraggableGridItem(
          child: GestureDetector(
            onTap: () async {
              controller.onUpdateListClick(i, isView: true);
            },
            child: SizedBox(
              height: 200,
              child: ClassesItem(
                post: controller.classessList.value[i],
                controller: controller,
              ),
            ),
          ),
          isDraggable: false,
        ),
      ]);
    }

    return Expanded(
      child: DraggableGridViewBuilder(
        controller: scrollController,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: ReoSparkSize.getWeb() ? 4 : 1,
          childAspectRatio: ReoSparkSize.getWeb()
              ? 2 > 1
                    ? Get.size.width / (Get.size.height / 1.8)
                    : false
                    ? Get.size.width / (Get.size.height / 15)
                    : Get.size.width / (Get.size.height / 5.8)
              : Get.size.width / (Get.size.height / 5.8),
        ),
        children: listOfDraggableGridItem,
        isOnlyLongPress: false,
        dragCompletion:
            (
              List<DraggableGridItem> list,
              int beforeIndex,
              int afterIndex,
            ) async {
              await listOfDraggableGridItem
                ..clear()
                ..addAll(list);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (scrollController.hasClients) {
                  final maxExtent = scrollController.position.maxScrollExtent;
                  final offset = savedOffset.clamp(0.0, maxExtent);
                  scrollController.animateTo(
                    offset,
                    duration: const Duration(milliseconds: 100),
                    curve: Curves.easeOut,
                  );
                }
              });
            },
        dragFeedback: (List<DraggableGridItem> list, int index) {
          return SizedBox(
            height: 150,
            width: 200,
            child: Center(
              child: RSText(controller.classessList.value[index].prName!),
            ),
          );

          // return SizedBox();
        },
        dragStarted: () {
          // Save current offset before drag starts
          if (scrollController.hasClients) {
            savedOffset = scrollController.offset;
          }
        },
        dragPlaceHolder: (List<DraggableGridItem> list, int index) {
          return PlaceHolderWidget(child: Container(color: RSColor.white));
        },
      ),
    );

    // return Obx(
    //   () => Column(
    //     children: [
    //       Expanded(
    //         child: Container(
    //           child:
    //               GetPlatform.isWeb ||
    //                   GetPlatform.isDesktop ||
    //                   GetPlatform.isWindows
    //               ? GridView.builder(
    //                   gridDelegate:
    //                       const SliverGridDelegateWithFixedCrossAxisCount(
    //                         crossAxisCount: 4,
    //                         childAspectRatio: 8 / 2,
    //                       ),
    //                   itemCount: controller.classessList.length,
    //                   itemBuilder: (context, index) => GestureDetector(
    //                     onTap: () => {
    //                       controller.onUpdateListClick(index, isView: true),
    //
    //                       // controller.onReady()
    //                     },
    //                     child: Obx(
    //                       () => SizedBox(
    //                         child: ClassesItem(
    //                           isEdit: isEdit,
    //                           post: controller.classessList[index],
    //                           controller: controller,
    //                           index: index,
    //                           isSelectedPosition: index,
    //                         ),
    //                       ),
    //                     ),
    //                   ),
    //                 )
    //               : ListView.builder(
    //                   itemCount: controller.classessList.length,
    //                   itemBuilder: (context, index) => GestureDetector(
    //                     onTap: () => {
    //                       controller.onUpdateListClick(index, isView: true),
    //                       // controller.onReady()
    //                     },
    //                     child: Obx(
    //                       () => ClassesItem(
    //                         isEdit: isEdit,
    //                         post: controller.classessList[index],
    //                         controller: controller,
    //                         index: index,
    //                         isSelectedPosition: index,
    //                       ),
    //                     ),
    //                   ),
    //                 ),
    //         ),
    //       ),
    //     ],
    //   ),
    // );
  }
}
