import 'package:studyville/constant/rs_u.dart';
import 'package:studyville/utils/rs_l_t_s_am.dart';
import 'package:image_picker/image_picker.dart';

import '../cbt_api/network_request.dart';
import '../model/img_pickholder.dart';

class CameraUtils {
  Future<String?> getImage(
      {ImageSource source = ImageSource.camera,
      required CameraDevice cameraDevice}) async {
    return _captureImagePlatformWise(source, cameraDevice);
  }

  Future<String?> _captureImagePlatformWise(
      ImageSource source, CameraDevice cameraDevice) async {
    String? img;
    try {
      /*if (Platform.isAndroid) {
        final camImage = await UtilsNative().openNativeCamera(
            isGallery: source == ImageSource.gallery,
            isFront: cameraDevice == CameraDevice.front);
        img = camImage.resObject?.path;
      } else if (Platform.isIOS) {
        img = await _captureImageFromPlugin(source, cameraDevice);
      }*/

      img = await _captureImageFromPlugin(source, cameraDevice);
    } on Exception {
      RSLTSAM.showSnack(message: "No Camera found");
    }
    return img;
  }

  Future<String?> _captureImageFromPlugin(
      ImageSource source, CameraDevice cameraDevice) async {
    final picker = ImagePicker();
    try {
      final pickedFile = await picker.pickImage(
        source: source,
        preferredCameraDevice: cameraDevice,
      );
      return pickedFile?.path;
    } catch (e) {
      RSLTSAM.showSnack(message: "ERROR Capturing Image $e");
      return null;
    }
  }

// ---------------------Upload image to server--------------------------
  Future<ImageUploadResponse?> uploadImage2Server(
    String destinationUrl,
    String localPath,
  ) async {
    NRequest networkRequest = NRequest();
    final imgResp = await networkRequest.uploadFile(
      destinationUrl,
      localPath,
    );
    if (imgResp['STATUS'] == 'SUCCESS') {
      return ImageUploadResponse(
          filename: imgResp['DATA']['PR_FILE'],
          url: RSUrls.cbtBaseUrl(imgResp['DATA']['PR_FILE']));
    } else {
      return null;
    }
  }
}
