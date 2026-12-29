// import 'package:chewie/chewie.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:video_player/video_player.dart';
//
// import '../../../constant/rs_u.dart';
// import '../../../utils/rs_l_t_s_am.dart';
// import '../../../utils/video_proxy_stub.dart'
// if (dart.library.io) '../../../utils/video_proxy_io.dart';
// import '../../rc_book_click_master/books_click_event_controller.dart';
//
// class MobileVideoPlayerController extends GetxController {
//   final String pageTitle;
//   final List videos;
//
//   MobileVideoPlayerController({
//     required this.pageTitle,
//     required this.videos,
//   });
//
//   VideoPlayerController? _videoController;
//   ChewieController? chewieController;
//   final LocalVideoProxy _videoProxy = LocalVideoProxy();
//   int _loadRequestId = 0;
//
//
//   final RxInt selectedIndex = 0.obs;
//   final RxBool isLoading = true.obs;
//   final RxBool isVideoReady = false.obs;
//   final RxString errorMessage = "".obs;
//   final RxMap<int, bool> isFavVideo = <int, bool>{}.obs;
//
//   @override
//   void onInit() {
//     super.onInit();
//     _syncInitialFavs();
//     if (videos.isNotEmpty) {
//       loadVideo(0);
//     } else {
//       isLoading.value = false;
//       errorMessage.value = "No videos available";
//     }
//   }
//
//   void _syncInitialFavs() {
//     if (Get.isRegistered<BookClickEventController>()) {
//       final parentCtrl = Get.find<BookClickEventController>();
//       isFavVideo.addAll(parentCtrl.isFavVideo);
//     }
//   }
//
//   Future<void> loadVideo(int index) async {
//     if (index < 0 || index >= videos.length) return;
//
//     final int requestId = ++_loadRequestId;
//     selectedIndex.value = index;
//     isLoading.value = true;
//     isVideoReady.value = false;
//     errorMessage.value = "";
//
//     await Future.delayed(const Duration(milliseconds: 50));
//     if (requestId != _loadRequestId) return;
//
//     await _disposePlayers();
//     if (requestId != _loadRequestId) return;
//
//     try {
//       final rawUrl = (videos[index]["video"] ?? "").toString().trim();
//       final videoUrl =
//       rawUrl.contains("http") ? rawUrl : RSUrls.cbtBaseUrl(rawUrl);
//
//       if (videoUrl.isEmpty) {
//         throw Exception("Video URL is empty");
//       }
//
//       final parsedUri = Uri.parse(_sanitizeVideoUrl(videoUrl));
//       const headers = {
//         'User-Agent':
//         'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36',
//         'Accept': '*/*',
//         'Connection': 'keep-alive',
//       };
//
//       try {
//         _videoController = VideoPlayerController.networkUrl(
//           parsedUri,
//           httpHeaders: headers,
//         );
//         await _videoController!.initialize();
//       } catch (directError) {
//         debugPrint("DIRECT STREAM ERROR ($parsedUri) => $directError");
//         try {
//           await _videoController?.dispose();
//         } catch (_) {}
//         _videoController = null;
//
//         if (requestId != _loadRequestId) return;
//
//         // Lightweight streaming pipe fallback (no file download to disk)
//         final proxyUri = await _videoProxy.start(parsedUri);
//         _videoController = VideoPlayerController.networkUrl(proxyUri);
//         await _videoController!.initialize();
//       }
//
//       if (requestId != _loadRequestId) {
//         await _disposePlayers();
//         return;
//       }
//
//       final videoId = videos[index]["id"] ?? 0;
//       if (Get.isRegistered<BookClickEventController>()) {
//         Get.find<BookClickEventController>().saveTrackerAPI(0, videoId);
//       }
//
//       final ratio = _videoController!.value.aspectRatio;
//
//       chewieController = ChewieController(
//         videoPlayerController: _videoController!,
//         autoPlay: true,
//         looping: false,
//         aspectRatio: ratio > 0 ? ratio : 16 / 9,
//         allowFullScreen: true,
//         allowMuting: true,
//         showControlsOnInitialize: false,
//         materialProgressColors: ChewieProgressColors(
//           playedColor: const Color(0xff735CFF),
//           handleColor: const Color(0xff5A47F4),
//           bufferedColor: const Color(0xffDCD5FF),
//           backgroundColor: Colors.grey.shade300,
//         ),
//         errorBuilder: (context, msg) {
//           return Center(
//             child: Padding(
//               padding: const EdgeInsets.all(12),
//               child: Text(
//                 "Playback Error: $msg",
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(color: Colors.red, fontSize: 12),
//               ),
//             ),
//           );
//         },
//       );
//
//       isVideoReady.value = true;
//     } catch (e) {
//       if (requestId != _loadRequestId) return;
//       debugPrint("MOBILE PLAYER ERROR => $e");
//       errorMessage.value = "Failed to load video. Please try again.";
//       RSLTSAM.showSnack(message: "Video load failed");
//     } finally {
//       if (requestId == _loadRequestId) {
//         isLoading.value = false;
//       }
//     }
//   }
//
//   String _sanitizeVideoUrl(String url) {
//     final trimmed = url.trim();
//     final qIndex = trimmed.indexOf('?');
//     final pathPart = qIndex == -1 ? trimmed : trimmed.substring(0, qIndex);
//     final queryPart = qIndex == -1 ? '' : trimmed.substring(qIndex);
//
//     final encodedPath = pathPart.contains('%')
//         ? pathPart.replaceAll(' ', '%20').replaceAll('#', '%23')
//         : Uri.encodeFull(pathPart).replaceAll('#', '%23');
//
//     return '$encodedPath$queryPart';
//   }
//
//   Future<void> toggleFav(int videoId) async {
//     if (Get.isRegistered<BookClickEventController>()) {
//       final parentCtrl = Get.find<BookClickEventController>();
//       await parentCtrl.addVideoFav(videoId);
//       isFavVideo[videoId] = parentCtrl.isFavVideo[videoId] ?? false;
//       isFavVideo.refresh();
//     }
//   }
//
//   Future<void> pauseVideo() async {
//     try {
//       await chewieController?.pause();
//       await _videoController?.pause();
//     } catch (_) {}
//   }
//
//   Future<void> _disposePlayers() async {
//     try {
//       await chewieController?.pause();
//       chewieController?.dispose();
//     } catch (_) {}
//     chewieController = null;
//
//     try {
//       await _videoController?.pause();
//       await _videoController?.dispose();
//     } catch (_) {}
//     _videoController = null;
//
//     await _videoProxy.dispose();
//   }
//
//
//   @override
//   void onClose() {
//     _disposePlayers();
//     super.onClose();
//   }
// }

import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

import '../../../constant/rs_c.dart';
import '../../../constant/rs_u.dart';
import '../../../utils/rs_l_t_s_am.dart';
import '../../../utils/video_proxy_stub.dart'
if (dart.library.io) '../../../utils/video_proxy_io.dart';
import '../../rc_book_click_master/books_click_event_controller.dart';

class MobileVideoPlayerController extends GetxController {
  final String pageTitle;
  final List videos;

  MobileVideoPlayerController({
    required this.pageTitle,
    required this.videos,
  });

  VideoPlayerController? _videoController;
  ChewieController? chewieController;
  final LocalVideoProxy _videoProxy = LocalVideoProxy();
  int _loadRequestId = 0;

  final RxInt selectedIndex = 0.obs;
  final RxBool isLoading = true.obs;
  final RxBool isVideoReady = false.obs;
  final RxString errorMessage = "".obs;
  final RxMap<int, bool> isFavVideo = <int, bool>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _syncInitialFavs();
    if (videos.isNotEmpty) {
      loadVideo(0);
    } else {
      isLoading.value = false;
      errorMessage.value = "No videos available";
    }
  }

  void _syncInitialFavs() {
    if (Get.isRegistered<BookClickEventController>()) {
      final parentCtrl = Get.find<BookClickEventController>();
      isFavVideo.addAll(parentCtrl.isFavVideo);
    }
  }

  Future<void> loadVideo(int index) async {
    if (index < 0 || index >= videos.length) return;

    final int requestId = ++_loadRequestId;
    selectedIndex.value = index;
    isLoading.value = true;
    isVideoReady.value = false;
    errorMessage.value = "";

    await Future.delayed(const Duration(milliseconds: 50));
    if (requestId != _loadRequestId) return;

    await _disposePlayers();
    if (requestId != _loadRequestId) return;

    try {
      final rawUrl = (videos[index]["video"] ?? "").toString().trim();
      final videoUrl =
      rawUrl.contains("http") ? rawUrl : RSUrls.cbtBaseUrl(rawUrl);

      if (videoUrl.isEmpty) {
        throw Exception("Video URL is empty");
      }

      final parsedUri = Uri.parse(_sanitizeVideoUrl(videoUrl));
      const headers = {
        'User-Agent':
        'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/131.0.0.0 Mobile Safari/537.36',
        'Accept': '*/*',
        'Connection': 'keep-alive',
      };

      try {
        _videoController = VideoPlayerController.networkUrl(
          parsedUri,
          httpHeaders: headers,
        );
        await _videoController!.initialize();
      } catch (directError) {
        debugPrint("DIRECT STREAM ERROR ($parsedUri) => $directError");
        try {
          await _videoController?.dispose();
        } catch (_) {}
        _videoController = null;

        if (requestId != _loadRequestId) return;

        final proxyUri = await _videoProxy.start(parsedUri);
        _videoController = VideoPlayerController.networkUrl(proxyUri);
        await _videoController!.initialize();
      }

      if (requestId != _loadRequestId) {
        await _disposePlayers();
        return;
      }

      final videoId = videos[index]["id"] ?? 0;
      if (Get.isRegistered<BookClickEventController>()) {
        Get.find<BookClickEventController>().saveTrackerAPI(0, videoId);
      }

      final ratio = _videoController!.value.aspectRatio;

      chewieController = ChewieController(
        videoPlayerController: _videoController!,
        autoPlay: true,
        looping: false,
        aspectRatio: ratio > 0 ? ratio : 16 / 9,
        allowFullScreen: true,
        allowMuting: true,
        showControlsOnInitialize: false,
        materialProgressColors: ChewieProgressColors(
          playedColor: RSColor.primary,
          handleColor: RSColor.dark,
          bufferedColor: RSColor.medieum.withOpacity(.35),
          backgroundColor: Colors.grey.shade300,
        ),
        errorBuilder: (context, msg) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                "Playback Error: $msg",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red, fontSize: 12),
              ),
            ),
          );
        },
      );

      isVideoReady.value = true;
    } catch (e) {
      if (requestId != _loadRequestId) return;
      debugPrint("MOBILE PLAYER ERROR => $e");
      errorMessage.value = "Failed to load video. Please try again.";
      RSLTSAM.showSnack(message: "Video load failed");
    } finally {
      if (requestId == _loadRequestId) {
        isLoading.value = false;
      }
    }
  }

  String _sanitizeVideoUrl(String url) {
    final trimmed = url.trim();
    final qIndex = trimmed.indexOf('?');
    final pathPart = qIndex == -1 ? trimmed : trimmed.substring(0, qIndex);
    final queryPart = qIndex == -1 ? '' : trimmed.substring(qIndex);

    final encodedPath = pathPart.contains('%')
        ? pathPart.replaceAll(' ', '%20').replaceAll('#', '%23')
        : Uri.encodeFull(pathPart).replaceAll('#', '%23');

    return '$encodedPath$queryPart';
  }

  Future<void> toggleFav(int videoId) async {
    if (Get.isRegistered<BookClickEventController>()) {
      final parentCtrl = Get.find<BookClickEventController>();
      await parentCtrl.addVideoFav(videoId);
      isFavVideo[videoId] = parentCtrl.isFavVideo[videoId] ?? false;
      isFavVideo.refresh();
    }
  }

  Future<void> pauseVideo() async {
    try {
      await chewieController?.pause();
      await _videoController?.pause();
    } catch (_) {}
  }

  Future<void> _disposePlayers() async {
    try {
      await chewieController?.pause();
      chewieController?.dispose();
    } catch (_) {}
    chewieController = null;

    try {
      await _videoController?.pause();
      await _videoController?.dispose();
    } catch (_) {}
    _videoController = null;

    await _videoProxy.dispose();
  }

  @override
  void onClose() {
    _disposePlayers();
    super.onClose();
  }
}
