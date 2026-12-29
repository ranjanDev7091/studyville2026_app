
import 'package:studyville/screens/online_exam/result/analysis_model.dart';

import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../model/response.dart';
import 'exam_details_model.dart';
import 'model_exam.dart';
import 'online_live_exam/live_exam_model.dart';

class ExamProvider {
  Future<void> getExamQuestionList({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<List<ExamQuestionList>> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    late List<ExamQuestionList> cbtData = List.empty(growable: true);
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          data['DATA'].forEach((v) {
            cbtData.add(ExamQuestionList.fromJson(v));
          });
        } catch (e) {}
        onSuccess(ApiResponse(
            isSuccess: (data["DATA"].length > 0),
            errorCause: data["MESSAGE"] ?? "",
            resObject: cbtData));
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> submitExam({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<int> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        var data1 = data["DATA"]['PR_TEST_DATA_ID'];
        onSuccess(ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"] ?? "",
            resObject: data["DATA"]['PR_TEST_PAPER']));
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> resultPartialExam({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<AnalysisReport> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"] ?? "",
            resObject: AnalysisReport.fromJson(data['DATA'])));
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> resultPartialExamWithPaper({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<ResultDataWithPaperModel> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        onSuccess(ApiResponse(
            isSuccess: (data["STATUS"] == "SUCCESS"),
            errorCause: data["MESSAGE"] ?? "",
            resObject: ResultDataWithPaperModel.fromJson(data['DATA'])));
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> getExamPaperQuestionList({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<List<ExamQuestionList>> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    late List<ExamQuestionList> cbtData = List.empty(growable: true);
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          data['DATA'].forEach((v) {
            cbtData.add(ExamQuestionList.fromJson(v));
          });
        } catch (e) {}
        onSuccess(ApiResponse(
            isSuccess: (data["DATA"].length > 0),
            errorCause: data["MESSAGE"] ?? "",
            resObject: cbtData));
      },
      onError: (error) => {onError(error)},
    );
  }

  Future<void> getExamQuestionListDet({
    required Map<String, dynamic> data,
    required String urlStr,
    String codeType = "",
    required Function() beforeSend,
    required Function(ApiResponse<ExamQuestionDetails> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    late ExamQuestionDetails cbtData;
    var url = RSUrls.cbtBaseUrl(urlStr);

    CbtRequest(url: url, data: data).postRequest(
      beforeSend: () => {beforeSend()},
      onSuccess: (data) {
        try {
          cbtData = ExamQuestionDetails.fromJson(data['DATA']);

          // cbtData.add(PrQuestion.fromJson(data['DATA']['PR_QUESTIONS']));
        } catch (e) {}
        onSuccess(ApiResponse(
            // isSuccess: (data['DATA']['PR_QUESTIONS'].length > 0),
            isSuccess: (data['STATUS'] == "SUCCESS"),
            errorCause: data["MESSAGE"] ?? "",
            resObject: cbtData));
      },
      onError: (error) => {onError(error)},
    );
  }
}
