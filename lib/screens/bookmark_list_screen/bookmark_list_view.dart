
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/rs_u.dart';
import 'bookmark_list_controller.dart';


class BookmarkListView extends StatelessWidget {
  const BookmarkListView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(BookmarkListController());
    return const BookmarkListViewPage();
  }
}

class BookmarkListViewPage extends GetView<BookmarkListController> {
  const BookmarkListViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.fetchBookmarkList();
    return Scaffold(
      backgroundColor: const Color(0xffD69A1E),
      appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: const Color(0xffD69A1E),
          title: Image.asset("assets/images/studyville_logo.png",
              height: 41, width: 175),
          actions: [
            GestureDetector(
                onTap: () => Get.back(),
                child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16,vertical: 8),
                    child: Container(
                        height: 46,
                        width: 85,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.5),
                            color: const Color(0xffF5E6C7)),
                        child: const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.arrow_back_ios,
                                  color: Color(0xff8F650F), size: 24),
                              Text('Back',
                                  style: TextStyle(
                                      fontSize: 15.68,
                                      color: Color(0xff8F650F),
                                      fontWeight: FontWeight.w700))
                            ]))))
          ]),
      body: Center(child: Container(
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.only(top: 16, left: 16),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
              ),
              color: Color(0xffF5E6C7)),
          child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Obx(() =>
              controller.isLoading.value ? const Center(child: CircularProgressIndicator()) : Column(
                children: [
                  Text(
                    'Activity Bookmark List',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff8F650F),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(padding: const EdgeInsets.symmetric(vertical: 16),itemCount: controller.bookmarkListModel.data!.length,  itemBuilder: (context, index) {
                      return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          width: MediaQuery.of(context).size.width,
                          child: Container(
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), color: const Color(0xffEED39D),),
                              child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 70,
                                          width: 70,
                                          decoration: BoxDecoration(
                                              image: DecorationImage(
                                                  image: NetworkImage(RSUrls.cbtBaseUrl(controller.bookmarkListModel.data![index].prBanner!)), fit: BoxFit.fill
                                              ),
                                              borderRadius: BorderRadius.circular(4),
                                              border: Border.all(width: 1, color: const Color(0xff8F650F))// Optional: rounded corners
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                RichText(
                                                    text: TextSpan(children: [
                                                      TextSpan(
                                                        text: "Book Name: ",
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w500,
                                                          color: Colors.black.withOpacity(0.6),
                                                        ),
                                                      ),
                                                      TextSpan(
                                                          text:
                                                          controller.bookmarkListModel.data![index].prBook,
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.normal,
                                                            color:
                                                            Colors.black.withOpacity(0.6),
                                                          ))
                                                    ])),
                                                const SizedBox(height: 8),
                                                RichText(
                                                    text: TextSpan(children: [
                                                      TextSpan(
                                                        text: "Topic Name: ",
                                                        style: TextStyle(
                                                          fontSize: 14,
                                                          fontWeight: FontWeight.w500,
                                                          color: Colors.black.withOpacity(0.6),
                                                        ),
                                                      ),
                                                      TextSpan(
                                                          text:
                                                              controller.bookmarkListModel.data![index].prTopicName,
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            fontWeight: FontWeight.normal,
                                                            color:
                                                            Colors.black.withOpacity(0.6),
                                                          ))
                                                    ])),
                                                const SizedBox(height: 8),
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.bookmark,
                                                      size: 18,
                                                      color: Colors.black.withOpacity(0.6),
                                                    ),
                                                    SizedBox(width: 8),
                                                    Text('Bookmarked',
                                                        style: TextStyle(
                                                            fontSize: 12, fontWeight: FontWeight.w600, color:
                                                        Colors.black.withOpacity(0.6),)),
                                                    Spacer(),
                                                    Container(
                                                      height: 25,
                                                      width: 25,
                                                      decoration: BoxDecoration(
                                                        color: Color(0xff8F650F),
                                                        borderRadius: BorderRadius.circular(4),
                                                      ),
                                                      child: Center(
                                                        child: IconButton(
                                                          onPressed: () {controller.updateBookmark(controller.bookmarkListModel.data![index].prActivityId!);},
                                                          icon: Icon(
                                                            Icons.delete,
                                                            color: Colors.white,
                                                            size: 15,
                                                          ),
                                                          padding: EdgeInsets.zero, // Remove extra padding
                                                          constraints: BoxConstraints(), // Remove default constraints
                                                        ),
                                                      ),
                                                    ),


                                                  ],
                                                )
                                              ]),
                                        )
                                      ]))));
                    }),
                  ),
                ],
              ))
          )
      )),
    );
  }

}
