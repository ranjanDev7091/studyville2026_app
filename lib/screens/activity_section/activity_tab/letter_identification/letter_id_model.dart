// //dummy json model
// import 'dart:convert';
//
// //here changed Image to CustomImage
// class LetterIdImages {
//   final List<CustomImage>? images;
//
//   LetterIdImages({
//     this.images,
//   });
//
//   factory LetterIdImages.fromJson(Map<String, dynamic> json) => LetterIdImages(
//     images: json["IMAGES"] == null ? [] : List<CustomImage>.from(json["IMAGES"]!.map((x) => CustomImage.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "IMAGES": images == null ? [] : List<dynamic>.from(images!.map((x) => x.toJson())),
//   };
// }
//
// class CustomImage {
//   final String? prImg;
//
//   CustomImage({
//     this.prImg,
//   });
//
//   factory CustomImage.fromJson(Map<String, dynamic> json) => CustomImage(
//     prImg: json["PR_IMG"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "PR_IMG": prImg,
//   };
// }
