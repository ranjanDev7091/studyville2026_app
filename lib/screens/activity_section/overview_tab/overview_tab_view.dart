import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../constant/rs_u.dart';
import '../activity_section_model.dart';
import '../activity_tab/letter_identification/letter_id_view.dart';
import 'overview_tab_controller.dart';

class OverviewTabView extends StatelessWidget {
  OverviewTabController controller = Get.put(OverviewTabController());
  final ValueNotifier<bool> showBottomNav = ValueNotifier(true);

  OverviewTabView({super.key}); //Notifier for bottom nav visibility

  @override
  Widget build(BuildContext context) {
    //final String id = (Get.arguments as String?) ?? 'default_id';

    //controller.bookActivityModel
    controller.fetchBookData(int.parse(Get.arguments ?? '0'));

    return Obx(
      () => controller.isLoading.value
          ? Container(
              color: Color(0xffF5E6C7),
              child: Center(child: CircularProgressIndicator()))
          : DefaultTabController(
              length: 2, // Number of tabs
              child: Scaffold(
                backgroundColor: Colors.white,
                appBar: PreferredSize(
                    preferredSize: const Size.fromHeight(310),
                    child: AppBar(
                        backgroundColor: const Color(0xffD69A1E),
                        leading: GestureDetector(
                          onTap: () {
                            Get.back();
                          },
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              Get.back();
                            },
                          ),
                        ),
                        actions: [
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: IconButton(
                              icon: const Icon(
                                Icons.share_outlined,
                                color: Colors.white,
                              ),
                              onPressed: () {},
                            ),
                          )
                        ],
                        flexibleSpace: Column(
                          children: [
                            const SizedBox(height: 150),
                            Stack(
                              children: [
                                Positioned(
                                    child: Container(
                                        height: 150,
                                        decoration: const BoxDecoration(
                                            gradient: LinearGradient(
                                                colors: [
                                                  Color(0xffD69A1E),
                                                  Colors.white,
                                                ],
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                stops: [0.5, 0.5])))),
                                Positioned(
                                  top: 30,
                                  left: 150,
                                  child: CircleAvatar(
                                      radius: 41,
                                      backgroundColor: Colors.grey,
                                      child: CircleAvatar(
                                          backgroundColor: Colors.white,
                                          radius: 40,
                                          child: Image.asset(
                                              "assets/images/english_logo.png"))),
                                ),
                                // const Positioned(
                                //   top: 125,
                                //   left: 170,
                                //   child: Text(
                                //     'English',
                                //     style: TextStyle(
                                //         fontWeight: FontWeight.bold,
                                //         fontSize: 14),
                                //   ),
                                // ),
                              ],
                            ),
                          ],
                        ),
                        bottom: TabBar(
                            onTap: (index) {
                              // Update the visibility of the bottom navigation bar based on the tab index
                              showBottomNav.value =
                                  (index == 0); // Show for Overview tab
                            },
                            indicator: BoxDecoration(
                              color: const Color(0xff8F650F),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            dividerColor: Colors.white,
                            indicatorSize: TabBarIndicatorSize.tab,
                            indicatorColor: const Color(0xff8F650F),
                            labelColor: const Color(0xffD69A1E),
                            unselectedLabelColor: Colors.white,
                            // Text color for unselected tabs
                            tabs: const [
                              Tab(
                                  child: Text(
                                'Overview',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              )),
                              Tab(
                                  child: Text(
                                'Activity',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 14),
                              ))
                            ]))),
                body: TabBarView(
                  children: <Widget>[
                    SingleChildScrollView(
                        child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                          const SizedBox(height: 8),
                          const Padding(
                              padding: EdgeInsets.only(left: 16, top: 8),
                              child: Text('Introduction',
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold))),
                          const SizedBox(height: 16),
                          Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 16),
                              child: Text(
                                  controller.bookActivityModel.data!
                                          .prActivityIntroduction ??
                                      "",
                                  //'These 100 worksheets will help build a strong language foundation for your child and include: Letter identification; Object Letter Match; Pre Writing Skills; Letter Tracing; Story Sequencing.',
                                  style: const TextStyle(fontSize: 12))),
                          Padding(
                              padding: const EdgeInsets.all(16),
                              child: Container(
                                height: 240,
                                child: ClipRRect(
                                    borderRadius: BorderRadius.circular(16),
                                    child: CachedNetworkImage(
                                        imageUrl: RSUrls.cbtBaseUrl(
                                            controller.bookActivityModel.data!
                                                .prActivityBanner!),
                                        placeholder: (context, url) => Container(
                                            color: Colors.white,
                                            child: const Center(
                                                child:
                                                    CircularProgressIndicator())),
                                        errorWidget: (context, url, error) =>
                                            const Center(
                                                child: Icon(Icons.error,
                                                    color: Colors.red)),
                                        fit: BoxFit.cover)),
                              ))
                        ])),
                    GridView.builder(
                      padding: const EdgeInsets.all(16),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.7),
                      itemCount: controller
                          .bookActivityModel.data!.prActivities!.length,
                      //itemCount: controller.content.length,
                      itemBuilder: (context, index) {
                        final activity = controller
                            .bookActivityModel.data!.prActivities![index];
                        //final content = controller.content[index];
                        return InkWell(
                          child: Container(
                            decoration: BoxDecoration(
                                color: const Color(0xffF5E6C7),
                                borderRadius: BorderRadius.circular(16)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(height: 5),
                                SizedBox(
                                  height: 150,
                                  child: Center(
                                    child: CachedNetworkImage(
                                        imageUrl: RSUrls.cbtBaseUrl(
                                            activity.prBanner!),
                                        placeholder: (context, url) => Container(
                                            color: Colors.white,
                                            child: const Center(
                                                child:
                                                    CircularProgressIndicator())),
                                        errorWidget: (context, url, error) =>
                                            const Center(
                                                child: Icon(Icons.error,
                                                    color: Colors.red)),
                                        fit: BoxFit.cover),
                                  ),
                                ),
                                const Divider(),
                                Padding(
                                  padding:
                                      const EdgeInsets.symmetric(horizontal: 8),
                                  child: Text(
                                    activity.prTopicName!,
                                    //content['text'],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12),
                                  ),
                                ),
                                Spacer(),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      Expanded(
                                          child: Container(
                                              height: 25,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                  color: Colors.grey
                                                      .withOpacity(0.5)),
                                              child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Icon(Icons.watch_later,
                                                        size: 15),
                                                    Text(
                                                        "${activity.prDuration} min",
                                                        style: TextStyle(
                                                            fontSize: 10)),
                                                  ]))),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Container(
                                          height: 25,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(4),
                                            color: const Color(0xffEED39D),
                                          ),
                                          child: Center(
                                            child: Text(
                                              "${controller.bookActivityModel.data!.prSubject}",
                                              style: TextStyle(
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w600),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          onTap: () => Get.to(BookView(prActivities: activity)),
                        );
                      },
                    ),
                  ],
                ),
                bottomNavigationBar: ValueListenableBuilder<bool>(
                  valueListenable: showBottomNav,
                  builder: (context, isVisible, child) {
                    return isVisible
                        ? InkWell(
                            onTap: () => Get.to(const ReadView()),
                            child: Container(
                              height: 55,
                              color: const Color(0xffF5E6C7),
                              child: const Center(
                                child: Text(
                                  'READ',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          )
                        : const SizedBox.shrink(); // Hide when not visible
                  },
                ),
              ),
            ),
    );
  }
}

class BookView extends StatelessWidget {
  OverviewTabController controller = Get.put(OverviewTabController());
  final PrActivity prActivities;

  BookView({super.key, required this.prActivities});

  @override
  Widget build(BuildContext context) {
    controller.isBookmarked.value = prActivities.prIsBookmarked.value;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
          backgroundColor: const Color(0xffD69A1E),
          leading: Padding(
              padding: const EdgeInsets.all(8.0),
              child: IconButton(
                  onPressed: () {
                    Get.back();
                  },
                  icon: const Icon(
                    Icons.close,
                    color: Colors.white,
                  )))),
      body: Padding(
          padding: EdgeInsets.only(left: 12, right: 12, top: 8),
          child: Column(children: [
            SizedBox(
              height: 20,
            ),
            ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Container(
                    width: MediaQuery.of(context).size.width,
                    height: 350,
                    color: const Color(0xffF5E6C7),
                    child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: CachedNetworkImage(
                            imageUrl: RSUrls.cbtBaseUrl(
                                prActivities.prBanner ?? ''),
                            placeholder: (context, url) => Container(
                                color: Colors.white,
                                child: const Center(
                                    child: CircularProgressIndicator())),
                            errorWidget: (context, url, error) => const Center(
                                child: Icon(Icons.error, color: Colors.red)),
                            fit: BoxFit.contain)))),
            SizedBox(height: 16),
            Row(
              children: [
                Obx(() => controller.isLoading.value ? ElevatedButton(style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xffD69A1E),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(15, 40)),onPressed: () {},
                    child: Center(child: CircularProgressIndicator(color: Colors.white))) :
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xffD69A1E),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(15, 40)),
                      onPressed: () {
                        controller.updateBookmark(prActivities.prActivityId!);
                        controller.isBookmarked.value = true;
                      },
                      child: Obx(
                        () => controller.isBookmarked.value ?
                        Row(
                          children: [
                            Icon(
                              Icons.bookmark,
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Text('Bookmarked',
                                style: TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.w600))
                          ],
                        ) :
                        Row(
                          children: [
                            Icon(
                              Icons.bookmark_border,
                              size: 18,
                            ),
                            SizedBox(width: 8),
                            Text('Bookmark',
                                style: TextStyle(
                                    fontSize: 12, fontWeight: FontWeight.w600))
                          ],
                        ),
                      )),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffD69A1E),
                        foregroundColor: Colors.white,
                        minimumSize: const Size(15, 40)),
                    child: const Row(children: [
                      Icon(Icons.share_outlined, size: 18),
                      SizedBox(width: 8),
                      Text('Share',
                          style: TextStyle(
                              fontSize: 12, fontWeight: FontWeight.w600))
                    ]),
                    onPressed: () {}),
              ],
            ),
          ])),
      bottomNavigationBar: InkWell(
        onTap: () => Get.to(LetterIdView(prActivities: prActivities)),
        child: Container(
          height: 55,
          //padding: EdgeInsets.symmetric(vertical: 10),
          color: const Color(0xffF5E6C7),
          child: const Center(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Start Activity',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(
                  width: 4,
                ),
                Icon(
                  Icons.arrow_forward,
                  size: 16,
                  color: Colors.black,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class ReadView extends StatelessWidget {
  const ReadView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xffD69A1E),
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: IconButton(
              onPressed: () {
                Get.back();
              },
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.white,
              )),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
            //mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 180,
                width: 120,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/images/image1.jpg"),
                        fit: BoxFit.fill)),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                height: 180,
                width: 120,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/images/image2.jpg"),
                        fit: BoxFit.fill)),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                height: 180,
                width: 120,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/images/image3.jpg"),
                        fit: BoxFit.fill)),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                height: 180,
                width: 120,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/images/image4.jpg"),
                        fit: BoxFit.fill)),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                height: 180,
                width: 120,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage("assets/images/image5.jpg"),
                        fit: BoxFit.fill)),
              )
            ]),
        // child: Column(
        //   children: [
        //     SizedBox(height: 8),
        //     Padding(
        //       padding: const EdgeInsets.only(right: 280, top: 8),
        //       child: Text(
        //         'Introduction',
        //         style:
        //         TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
        //       ),
        //     ),
        //     Padding(
        //       padding: const EdgeInsets.all(12),
        //       child: Text(
        //         'These 100 worksheets will help build a strong language foundation for your child and include: Letter identification; Object Letter Match; Pre Writing Skills; Letter Tracing; Story Sequencing.',
        //         style: TextStyle(fontSize: 13),
        //       ),
        //     ),
        //     Padding(
        //       padding: const EdgeInsets.all(16),
        //       child: Container(
        //         height: 300,
        //         decoration: BoxDecoration(
        //           borderRadius: BorderRadius.circular(8),
        //           image: DecorationImage(
        //             image: AssetImage("assets/images/studying_img.jpg"),
        //             fit: BoxFit.fill,
        //           ),
        //         ),
        //       ),
        //     ),
        //   ],
        // ),
      ),
    );
  }
}
