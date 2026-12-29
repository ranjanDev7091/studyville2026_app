import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:get/get.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../db/cache/preference_handler.dart';
import '../../model/rs_books_model.dart';
import '../../rs_repo/rs_repo_list.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../rc_book_click_master/books_click_event_binding.dart';
import '../rc_book_click_master/books_click_event_view.dart';

class MagicScannerController extends GetxController {
  final MobileScannerController scannerController =
  MobileScannerController();

  final RxBool hasPermission = false.obs;
  final RxBool isLoading = false.obs;
  final RxBool isScanning = false.obs;

  @override
  void onInit() {
    super.onInit();
    requestPermission();
  }

  Future<void> requestPermission() async {
    final status = await Permission.camera.request();
    hasPermission.value = status.isGranted;
  }

  Future<void> onDetect(BarcodeCapture capture) async {
    if (isScanning.value || isLoading.value) return;

    if (capture.barcodes.isEmpty) return;

    final code = capture.barcodes.first.rawValue;

    if (code == null || code.trim().isEmpty) return;

    isScanning.value = true;

    await scannerController.stop();

    await getVideoByScan(code.trim());
  }

  Future<void> getVideoByScan(String qrCode) async {
    isLoading.value = true;

    final token = await prefHandler.getUserToken();

    RSRepo().getPostQr(
      data: {
        "PR_TOKEN": token,
        "PR_QR_CODE": qrCode.split("/").last,
      },
      urlStr: "content-api/book-scan-by-qrcode",
      codeType: "CBT_BOOK",
      beforeSend: () {},
      onSuccess: (posts) async {
        isLoading.value = false;

        if (posts.isSuccess && posts.resObject != null) {
          Get.off(
                () => BookClickEvent(posts.resObject as BooksData),
            binding: BookClickEventBinding(),
          );
        } else {
          RSLTSAM.showSnack(
            title: "Alert!!",
            message: posts.errorCause.isEmpty
                ? "Data Not Found!!"
                : posts.errorCause,
            contentType: ContentType.failure,
          );

          await _restartScanner();
        }
      },
      onError: (error) async {
        isLoading.value = false;

        RSLTSAM.showSnack(
          title: "Alert!!",
          message: error.toString(),
          contentType: ContentType.failure,
        );

        await _restartScanner();
      },
    );
  }

  Future<void> _restartScanner() async {
    await Future.delayed(const Duration(seconds: 2));

    isScanning.value = false;

    if (!Get.isRegistered<MagicScannerController>()) return;

    try {
      await scannerController.start();
    } catch (_) {}
  }

  @override
  void onClose() {
    try {
      scannerController.dispose();
    } catch (_) {}

    super.onClose();
  }
}