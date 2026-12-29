import 'package:cached_network_image/cached_network_image.dart';
import 'package:studyville/constant/rs_u.dart';
import 'package:studyville/model/category_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:octo_image/octo_image.dart';
import '../../constant/rs_c.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'rs_category_controller.dart';

class CategoryItem extends StatelessWidget {
  final CategoryModel post;
  final CategoryController controller;
  final int isSelectedPosition;

  const CategoryItem({
    super.key,
    required this.post,
    required this.controller,
    required this.isSelectedPosition,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      //elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color:  RSColor.light,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
              flex: 1,
              child: post.prIcon!.isNotEmpty
                  ? GetPlatform.isWeb||GetPlatform.isDesktop||GetPlatform.isWindows
                      ? OctoImage(
                          image: NetworkImage(post.prIcon!),
                          progressIndicatorBuilder: (context, progress) {
                            double? value;
                            var expectedBytes = progress?.expectedTotalBytes;
                            if (progress != null && expectedBytes != null) {
                              value = progress.cumulativeBytesLoaded /
                                  expectedBytes;
                            }
                            return CircularProgressIndicator(value: value);
                          },
                          errorBuilder: (context, error, stacktrace) =>
                              const Icon(Icons.error),
                        )
                      : ClipRect(
                          child: CachedNetworkImage(
                            imageUrl: RSUrls.cbtBaseUrl(post.prIcon!),
                            placeholder: (context, url) => Center(
                              child: GetPlatform.isIOS
                                  ? const CupertinoActivityIndicator()
                                  : const CircularProgressIndicator(),
                            ),
                            errorWidget: (context, url, error) =>
                                const Icon(Icons.error),
                            fit: BoxFit.fitHeight,
                            // fit: widget.imageHeight > 0 ? BoxFit.cover : BoxFit.fitWidth,
                          ),
                        )
                  : ClipRect(
                      child: post.prIcon!.isNotEmpty ? Image.network(
                        RSUrls.baseUrl(post.prIcon!),
                        height: 100,
                      ): Image.asset(
                        'assets/images/default-category-img.jpg',
                        height: 100,
                      ),
                    ),
            ),
            Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: RSText(
                    post.prName!,
                    style: TStyle.f16_B.styleWith(
                      color:Colors.black,
                    ),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
