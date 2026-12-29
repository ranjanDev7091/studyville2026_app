import 'package:studyville/screens/report_problem_screen/report_model.dart';

import '../../cbt_api/cbt_api.dart';
import '../../constant/rs_u.dart';
import '../../model/response.dart';
import '../../utils/rs_l_t_s_am.dart';
class ReportRepo{
   IssueListModel issueList =  IssueListModel();

  Future<void> reportFormRepo({
    required Map<String, dynamic> reqData,
    required Function() beforeSend,
    required Function(ApiResponse posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(url: RSUrls.reportFormSubmit, data: reqData, isStandredData: false).postRequest(
        beforeSend: () => {if (beforeSend != null) beforeSend()},
        onSuccess: (data) {
          onSuccess(ApiResponse(isSuccess: (data["STATUS"] == "SUCCESS"), errorCause: data['MESSAGE'] ?? ""));
        },
        onError: onError);
  }




  Future<void> getIssuesList({
    required Map<String, dynamic> resdata,
    required Function() beforeSend,
    required Function(ApiResponse<IssueListModel> posts) onSuccess,
    required Function(dynamic error) onError,
  }) async {
    CbtRequest(url: RSUrls.getIssueList, data: resdata, isStandredData: false).postRequest(
      beforeSend: () => {if (beforeSend != null) beforeSend()},
      onSuccess: (data) {
        try {
          if(data["STATUS"]=='SUCCESS'){
            issueList = IssueListModel.fromJson(data);
          }
        } catch (e) {
          RSLTSAM.reosparkLog(e.toString());
        }
        onSuccess(ApiResponse(
            isSuccess: (data["STATUS"]=='SUCCESS'),
            errorCause: data["MESSAGE"] ?? "",
            resObject: issueList));
      },
      onError: (error) => {if (onError != null) onError(error)},
    );
  }
}
