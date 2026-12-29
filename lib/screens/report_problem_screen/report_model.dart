import 'dart:convert';

class IssueListModel {
  final String? status;
  final String? message;
  final List<Datum>? data;

  IssueListModel({
    this.status,
    this.message,
    this.data,
  });

  factory IssueListModel.fromJson(Map<String, dynamic> json) => IssueListModel(
    status: json["STATUS"],
    message: json["MESSAGE"],
    data: json["DATA"] == null ? [] : List<Datum>.from(json["DATA"]!.map((x) => Datum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "STATUS": status,
    "MESSAGE": message,
    "DATA": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class Datum {
  final int? prId;
  final String? prSubject;
  final String? prRemarks;
  final String? prFile;
  final int? prStatus;
  final DateTime? prCreatedAt;
  final DateTime? prModifiedAt;
  final int? prUser;

  Datum({
    this.prId,
    this.prSubject,
    this.prRemarks,
    this.prFile,
    this.prStatus,
    this.prCreatedAt,
    this.prModifiedAt,
    this.prUser,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    prId: json["PR_ID"],
    prSubject: json["PR_SUBJECT"],
    prRemarks: json["PR_REMARKS"],
    prFile: json["PR_FILE"],
    prStatus: json["PR_STATUS"],
    prCreatedAt: json["PR_CREATED_AT"] == null ? null : DateTime.parse(json["PR_CREATED_AT"]),
    prModifiedAt: json["PR_MODIFIED_AT"] == null ? null : DateTime.parse(json["PR_MODIFIED_AT"]),
    prUser: json["PR_USER"],
  );

  Map<String, dynamic> toJson() => {
    "PR_ID": prId,
    "PR_SUBJECT": prSubject,
    "PR_REMARKS": prRemarks,
    "PR_FILE": prFile,
    "PR_STATUS": prStatus,
    "PR_CREATED_AT": prCreatedAt?.toIso8601String(),
    "PR_MODIFIED_AT": prModifiedAt?.toIso8601String(),
    "PR_USER": prUser,
  };
}
