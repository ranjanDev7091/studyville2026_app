

import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';

import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../model/response.dart';
import 'ai_advisor_model.dart';

class AiAdvisorRepo {
  List<AiChapterModel> chapterList = List.empty(growable: true);

  /// In-memory fallback for Web (since dart:io File isn't supported on Web)
  static final Map<String, List<AiChatSession>> _webMemoryHistory = {};

  Future<void> callChapterListApi({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse<List<AiChapterModel>> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    chapterList.clear();
    CbtRequest(
      url: RSUrls.aiChapterList,
      data: reqData,
      isStandredData: false,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          if (data["STATUS"] == "SUCCESS" && data["DATA"] is List) {
            for (var item in data["DATA"]) {
              chapterList.add(
                AiChapterModel.fromJson(Map<String, dynamic>.from(item)),
              );
            }
          }
          onSuccess(
            ApiResponse(
              isSuccess: data["STATUS"] == "SUCCESS",
              errorCause: data["MESSAGE"] ?? "",
              resObject: chapterList,
            ),
          );
        } catch (e) {
          onError(e);
        }
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> callOpenAiKeyApi({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse<AiKeyModel> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(
      url: RSUrls.openAiKey,
      data: reqData,
      isStandredData: false,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          AiKeyModel? keyModel;
          if (data["STATUS"] == "SUCCESS" && data["DATA"] is Map) {
            keyModel = AiKeyModel.fromJson(
              Map<String, dynamic>.from(data["DATA"]),
            );
          }
          onSuccess(
            ApiResponse(
              isSuccess: data["STATUS"] == "SUCCESS" && keyModel != null,
              errorCause: data["MESSAGE"] ?? "",
              resObject: keyModel,
            ),
          );
        } catch (e) {
          onError(e);
        }
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> callChapterPdfKeyApi({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse<String> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(
      url: RSUrls.chapterPdfKey,
      data: reqData,
      isStandredData: false,
    ).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          String pdfKey = "";
          if (data["STATUS"] == "SUCCESS" && data["DATA"] is Map) {
            pdfKey = (data["DATA"]["PR_PDF_KEY"] ?? "").toString();
          }
          onSuccess(
            ApiResponse(
              isSuccess: data["STATUS"] == "SUCCESS" && pdfKey.isNotEmpty,
              errorCause: data["MESSAGE"] ?? "",
              resObject: pdfKey,
            ),
          );
        } catch (e) {
          onError(e);
        }
      },
      onError: (error) => {onError(error)},
    );
  }

  // Future<void> callAskOpenAiApi(
  //     {
  //   required String apiKey,
  //   required Map<String, dynamic> reqData,
  //   required Function() beforeSend,
  //   required Function(ApiResponse<String> posts) onSuccess,
  //   required Function(dynamic error) onError,
  // }) async
  // {
  //   beforeSend();
  //   try {
  //     final connect = GetConnect(timeout: const Duration(seconds: 60));
  //     final response = await connect.post(
  //       "https://api.openai.com/v1/responses",
  //       reqData,
  //       headers: {
  //         "Authorization": "Bearer $apiKey",
  //         "Content-Type": "application/json",
  //       },
  //     );
  //
  //     final resData = response.body;
  //     final String replyText = _extractOpenAiText(resData);
  //
  //     onSuccess(
  //       ApiResponse(
  //         isSuccess: response.statusCode == 200 && replyText.isNotEmpty,
  //         errorCause: replyText.isEmpty
  //             ? (response.statusText ?? "Unable to get AI response")
  //             : "",
  //         resObject: replyText,
  //       ),
  //     );
  //   } catch (e) {
  //     onError(e);
  //   }
  // }

  Future<void> callAskOpenAiApi({
    required String apiKey,
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse<String> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    beforeSend();
    try {
      final dio = Dio();
      final response = await dio.post(
        "https://api.openai.com/v1/responses",
        data: reqData,
        options: Options(
          headers: {
            "Authorization": "Bearer ${apiKey.trim()}",
            "Content-Type": "application/json",
          },
          validateStatus: (status) => true,
        ),
      );

      final resData = response.data;
      if (response.statusCode != 200) {
        debugPrint(
          "OPENAI ERROR => ${response.statusCode} | $resData",
        );
      }

      final String replyText = _extractOpenAiText(resData);

      onSuccess(
        ApiResponse(
          isSuccess: response.statusCode == 200 && replyText.isNotEmpty,
          errorCause: replyText.isEmpty
              ? (response.statusMessage ?? "Unable to get AI response")
              : "",
          resObject: replyText,
        ),
      );
    } catch (e) {
      debugPrint("OPENAI EXCEPTION => $e");
      onError(e);
    }
  }


  String _extractOpenAiText(dynamic resData) {
    if (resData is! Map) return "";

    if (resData["output_text"] != null &&
        resData["output_text"].toString().trim().isNotEmpty) {
      return resData["output_text"].toString().trim();
    }

    final buffer = StringBuffer();
    if (resData["output"] is List) {
      for (final out in resData["output"]) {
        if (out is Map && out["content"] is List) {
          for (final c in out["content"]) {
            if (c is Map && c["text"] != null) {
              if (buffer.isNotEmpty) buffer.writeln();
              buffer.write(c["text"].toString().trim());
            }
          }
        }
      }
    }
    return buffer.toString().trim();
  }

  /// Local persistent chat history (safe fallback while backend history API is 403)
  String _historyKey(String bookId, int chapterId) =>
      "ai_chat_${bookId}_$chapterId";

  Future<List<AiChatSession>> loadLocalChatHistory({
    required String bookId,
    required int chapterId,
  }) async {
    final key = _historyKey(bookId, chapterId);
    if (kIsWeb) {
      return List<AiChatSession>.from(_webMemoryHistory[key] ?? []);
    }

    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File("${dir.path}/$key.json");
      if (!await file.exists()) return [];

      final raw = await file.readAsString();
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .whereType()
            .map((e) => AiChatSession.fromJson(Map<String, dynamic>.from(e)))
            .toList();
      }
    } catch (e) {
      debugPrint("LOCAL CHAT LOAD ERROR => $e");
    }
    return [];
  }

  Future<void> saveLocalChatHistory({
    required String bookId,
    required int chapterId,
    required List<AiChatSession> sessions,
  }) async {
    final key = _historyKey(bookId, chapterId);
    final nonEmptySessions =
    sessions.where((s) => s.messages.isNotEmpty).toList();

    if (kIsWeb) {
      _webMemoryHistory[key] = List<AiChatSession>.from(nonEmptySessions);
      return;
    }

    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File("${dir.path}/$key.json");
      final encoded =
      jsonEncode(nonEmptySessions.map((s) => s.toJson()).toList());
      await file.writeAsString(encoded);
    } catch (e) {
      debugPrint("LOCAL CHAT SAVE ERROR => $e");
    }
  }
}

