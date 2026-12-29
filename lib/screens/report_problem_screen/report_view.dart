import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../constant/rs_u.dart';
import '../../widget/cbt_Image_picker.dart';
import 'report_controller.dart';

class ReportView extends StatelessWidget {
  const ReportView({super.key});

  @override
  Widget build(BuildContext context) {
    Get.put(ReportController());
    return const ReportViewPage();
  }
}

class ReportViewPage extends GetView<ReportController> {
  const ReportViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getReportList();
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
      body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          width: MediaQuery.of(context).size.width,
          margin: const EdgeInsets.only(top: 16, left: 16),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
              ),
              color: Color(0xffF5E6C7)),
          child: Obx(() =>
          controller.isLoading.value ? const Center(child: CircularProgressIndicator()) : ListView.builder(padding: const EdgeInsets.symmetric(vertical: 16),itemCount: controller.issueListData.value.data!.length,  itemBuilder: (context, index) {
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
                              controller.issueListData.value.data![index].prFile!.isEmpty? const SizedBox.shrink():
                              Container(
                                height: 70,
                                width: 70,
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: NetworkImage(controller.issueListData.value.data![index].prFile!)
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
                                              text:
                                              "Subject: ",
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                                color: Colors.black.withOpacity(0.6),
                                              ),
                                            ),
                                            TextSpan(
                                                text:
                                                controller.issueListData.value.data![index].prSubject,
                                                style: TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color:
                                                  Colors.black.withOpacity(0.6),
                                                ))
                                          ])),
                                      const SizedBox(height: 8),
                                      RichText(
                                          text: TextSpan(children: [
                                            TextSpan(
                                              text: "Remark: ",
                                              style: TextStyle(
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                                color: Colors.black.withOpacity(0.6),
                                              ),
                                            ),
                                            TextSpan(
                                                text:
                                                controller.issueListData.value.data![index].prRemarks,
                                                style: TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.normal,
                                                  color:
                                                  Colors.black.withOpacity(0.6),
                                                ))
                                          ]))
                                    ]),
                              )
                            ]))));
          }))),
      floatingActionButton: GestureDetector(
        onTap: () {
          showDialog(
              context: context,
              builder: (BuildContext context) {
                return Dialog(
                    backgroundColor: const Color(0xffF5E6C7),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: SingleChildScrollView(
                          child:
                              Column(mainAxisSize: MainAxisSize.min, children: [
                            //SizedBox(height: 22),
                            Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  const Text("Report a Problem Form",
                                      style: TextStyle(
                                          color: Color(0xff8F650F),
                                          fontWeight: FontWeight.w900,
                                          fontSize: 22)),
                                  const SizedBox(width: 5),
                                  GestureDetector(
                                    onTap: () {
                                      Get.back();
                                    },
                                    child: const CircleAvatar(
                                        backgroundColor: Color(0xff8F650F),
                                        radius: 15,
                                        child: Icon(
                                          Icons.close,
                                          color: Color(0xffF5E6C7),
                                          size: 20,
                                        )),
                                  )
                                ]),
                            const SizedBox(height: 16),
                            subject_widget(),
                            const SizedBox(height: 4),
                            remark_widget(),
                            const SizedBox(height: 4),
                            Row(children: [
                              Icon(
                                Icons.add,
                                size: 20,
                                color: Colors.black.withOpacity(0.5),
                              ), // Attach Image Icon
                              Text("Attach Image",
                                  style: TextStyle(
                                      color: Colors.black.withOpacity(0.5),
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600))
                            ]),
                            const SizedBox(height: 4),
                            image_widget(),
                            const SizedBox(height: 20),
                            submit_button(),
                          ]),
                        )));
              });
        },
        child: Container(
          height: 50,
          width: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: const Color(0xff8F650F),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.create, color: Colors.white, size: 20),
              SizedBox(width: 8),
              Text(
                'Fill Form',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget subject_widget() {
    return TextField(
      controller: controller.subjectController,
      decoration: InputDecoration(
        hintText: 'Subject*',
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xffD69A1E)), // Border color
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
              color: Color(0xffD69A1E), width: 2), // Focused border color
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              const BorderSide(color: Color(0xffD69A1E)), // Default border color
        ),
        prefixIcon: const Icon(Icons.subject, color: Color(0xffD69A1E)),
      ),
      cursorColor: const Color(0xffD69A1E),
      maxLength: 100,
    );
  }

  Widget remark_widget() {
    return TextField(
      controller: controller.remarkController,
      decoration: InputDecoration(
        hintText: 'Remark*',
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xffD69A1E)), // Border color
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(
              color: Color(0xffD69A1E), width: 2), // Focused border color
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:
              const BorderSide(color: Color(0xffD69A1E)), // Default border color
        ),
        prefixIcon: const Padding(
          padding: EdgeInsets.only(bottom: 165),
          child: Icon(Icons.description_outlined, color: Color(0xffD69A1E)),
        ),
      ),
      maxLines: 8,
      cursorColor: const Color(0xffD69A1E),
      maxLength: 500,
    );
  }

  Widget image_widget() {
    return Row(
      children: [
        SizedBox(
            width: 100,
            height: 100,
            child: ClipRRect(
                child: CBOImagePicker(
                    height: 100,
                    isServerUpload: true,
                    width: 100,
                    title: "",
                    uploadUrl:
                        RSUrls.cbtBaseUrl("common-api/file-data-upload"),
                    alreadyUploadedUrl:
                        controller.imagePicker.value.imgWebUrl.isEmpty
                            ? RSUrls.cbtBaseUrl("media/default-img.png")
                            : controller.imagePicker.value.imgWebUrl,
                    imgPathCallBack: (img) {
                      controller.updateImg(img);
                    },
                    isGallery: true))),
      ],
    );
  }

  Widget submit_button() {
    return ElevatedButton(
      onPressed: () async {
        await controller.reportFormSubmit();
      },
      child: const Text(
        'Submit',
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
      ),
      style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xffD69A1E),
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 120, vertical: 10),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
    );
  }
}
