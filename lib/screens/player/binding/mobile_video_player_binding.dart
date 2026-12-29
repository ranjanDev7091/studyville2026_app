import 'package:get/get.dart';
import '../controller/mobile_video_player_controller.dart';

class MobileVideoPlayerBinding extends Bindings {
  final String title;
  final List videos;

  MobileVideoPlayerBinding({
    required this.title,
    required this.videos,
  });

  @override
  void dependencies() {
    Get.lazyPut<MobileVideoPlayerController>(
          () => MobileVideoPlayerController(
        pageTitle: title,
        videos: videos,
      ),
    );
  }
}