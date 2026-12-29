import 'package:studyville/screens/report_problem_screen/report_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../db/cache/preference_handler.dart';
import '../../model/img_pickholder.dart';
import '../../utils/rs_l_t_s_am.dart';
import 'report_repo.dart';



class ReportController extends GetxController {
  TextEditingController subjectController = TextEditingController();
  TextEditingController remarkController = TextEditingController();
  Rx<IssueListModel> issueListData = IssueListModel().obs;
  RxBool isLoading = false.obs;


  Rx<ImgPickHolder> imagePicker = ImgPickHolder("",
      imgWebUrl: "", fileName: "", imgFile: null, isUploaded: true)
      .obs;


  Future<void> reportFormSubmit() async {
    if (subjectController.text.isEmpty && remarkController.text.isEmpty) {
      Get.dialog(
        AlertDialog(backgroundColor: Color(0xffF5E6C7),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Center(child: Text('Error')),
          content: Text('Please fill Subject and Remark before submitting'),
          actions: [
            TextButton(style: TextButton.styleFrom(backgroundColor: Color(0xffD69A1E)),
              onPressed: () {
                Get.back();
              },
              child: Text('OK', style: TextStyle(color: Colors.white),),
            ),
          ],
        ),
        barrierDismissible: false, // Prevent dismissing by tapping outside
      );
      return;
    }
    else if (subjectController.text.isEmpty){
      Get.dialog(
        AlertDialog(backgroundColor: Color(0xffF5E6C7),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Center(child: Text('Error')),
          content: Text('Please fill Subject before submitting'),
          actions: [
            TextButton(style: TextButton.styleFrom(backgroundColor: Color(0xffD69A1E)),
              onPressed: () {
                Get.back();
              },
              child: Text('OK', style: TextStyle(color: Colors.white),),
            ),
          ],
        ),
        barrierDismissible: false, // Prevent dismissing by tapping outside
      );
      return;
    } else if (remarkController.text.isEmpty){
      Get.dialog(
        AlertDialog(backgroundColor: Color(0xffF5E6C7),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Center(child: Text('Error')),
          content: Text('Please fill Remark before submitting'),
          actions: [
            TextButton(style: TextButton.styleFrom(backgroundColor: Color(0xffD69A1E)),
              onPressed: () {
                Get.back();
              },
              child: Text('OK', style: TextStyle(color: Colors.white),),
            ),
          ],
        ),
        barrierDismissible: false, // Prevent dismissing by tapping outside
      );
      return;
    }
    isLoading.value = true;
    String? token = await prefHandler.getUserToken();
    try {
      ReportRepo().reportFormRepo(
          reqData: {
            "PR_TOKEN": token,
            "PR_SUBJECT": subjectController.text,
            "PR_REMARKS": remarkController.text,
            "PR_FILE": imagePicker.value.imgWebUrl,
          },
          beforeSend: () {},
          onSuccess: (data) {
            if (data.isSuccess) {
              isLoading.value = false;
              Get.back();
              getReportList();
              Get.dialog(
                AlertDialog(
                  backgroundColor: Color(0xffF5E6C7),shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  title: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Text(
                          'Success',
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Icon(
                        Icons.check_circle_outline,
                        color: Colors.green,
                        size: 60,
                      ),
                    ],
                  ),
                  content: Text("Issue submitted successfully!", textAlign: TextAlign.center,),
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
                barrierDismissible: false, // Prevent dismissing by tapping outside
              );
            } else {
              RSLTSAM.showSnack(message:data!.errorCause);
              isLoading.value = false;
            }
          },
          onError: (error) => RSLTSAM.showSnack(message:error.toString()));
    } catch (e) {
      print(e);
    }
  }


  Future<void> getReportList() async {
    isLoading.value = true;
    String? token = await prefHandler.getUserToken();
    ReportRepo().getIssuesList(
        resdata: {
      "PR_TOKEN": token
    },
        beforeSend: () {},
        onSuccess: (data) {
          isLoading.value = false;
          issueListData.value = data.resObject!;

        },
        onError: (error) {
          isLoading.value = false;
        });
  }



  @override
  void onClose() {
    //subjectController.dispose();
    //remarkController.dispose();
    super.onClose();
  }

  void updateImg(ImgPickHolder img) {
    imagePicker.value = img;
  }
}
