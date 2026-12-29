
class UserProfileModel {
  String? prToken;
  String? prName;
  String? prEmail;
  DateTime? prDob;
  String? prGender;
  String? prAddress;
  String? prState;
  String? prPincode;
  String? prProfilePic;
  String? prAboutMe;

  UserProfileModel({
    this.prToken,
    this.prName,
    this.prEmail,
    this.prDob,
    this.prGender,
    this.prAddress,
    this.prState,
    this.prPincode,
    this.prProfilePic,
    this.prAboutMe,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) => UserProfileModel(
    prToken: json["PR_TOKEN"],
    prName: json["PR_NAME"],
    prEmail: json["PR_EMAIL"],
    prDob: json["PR_DOB"] == null ? null : DateTime.parse(json["PR_DOB"]),
    prGender: json["PR_GENDER"],
    prAddress: json["PR_ADDRESS"],
    prState: json["PR_STATE"],
    prPincode: json["PR_PINCODE"],
    prProfilePic: json["PR_PROFILE_PIC"],
    prAboutMe: json["PR_ABOUT_ME"],
  );

  Map<String, dynamic> toJson() => {
    "PR_TOKEN": prToken,
    "PR_NAME": prName,
    "PR_EMAIL": prEmail,
    "PR_DOB": "${prDob!.year.toString().padLeft(4, '0')}-${prDob!.month.toString().padLeft(2, '0')}-${prDob!.day.toString().padLeft(2, '0')}",
    "PR_GENDER": prGender,
    "PR_ADDRESS": prAddress,
    "PR_STATE": prState,
    "PR_PINCODE": prPincode,
    "PR_PROFILE_PIC": prProfilePic,
    "PR_ABOUT_ME": prAboutMe,
  };
}
