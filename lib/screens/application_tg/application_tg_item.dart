import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../constant/rs_c.dart';
import '../../model/application_tg_model.dart';
import '../../utils/rs_l_t_s_am.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'application_tg_controller.dart';

class AppliationTGItem extends StatelessWidget {
  final ApplicationTg post;
  final ApplicationTgController controller;

  AppliationTGItem({super.key, required this.post, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Card(
      //elevation: 10,
      color: RSColor.light,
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
                  ? ClipRect(child: Image.network(post.prIcon?? "", height: 60))
                  : ClipRect(
                      child: Image.asset(
                        'assets/images/blackboard.png',
                        height: 60,
                      ),
                    ),
            ),
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    RSText(
                      post.prName!,
                      style: TStyle.f16_B.styleWith(color: Colors.black),
                    ),
                    RSText(
                      post.prCategory!.prName!,
                      style: TStyle.f14_R.styleWith(color: Colors.black),
                    ),

                    RSText(
                      post.prSubject!.prName!,
                      style: TStyle.f14_R.styleWith(color: Colors.black),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: RSText(
                            post.prClass!.prName!,
                            style: TStyle.f14_R.styleWith(color: Colors.black),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            if (post.prPackageUrl!.isEmpty) {
                              RSLTSAM.showSnack(
                                message: "Data Not Available",
                                contentType: ContentType.failure,
                              );
                            } else {
                              _launchURL(post.prPackageUrl!);
                            }
                          },
                          child: Card(
                            color: RSColor.primary,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 4,
                              ),
                              child: RSText(
                                "Click",
                                style: TStyle.f10_B.styleWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 5),
                        if(!post.prOfflinePackage!.isEmpty)
                        InkWell(
                          onTap: () {
                            if (post.prOfflinePackage!.isEmpty) {
                              RSLTSAM.showSnack(
                                message: "Data Not Available",
                                contentType: ContentType.failure,
                              );
                            } else {
                              _launchURL(post.prOfflinePackage!);
                            }
                          },
                          child: Card(
                            color: RSColor.primary,
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 8.0,
                                vertical: 4,
                              ),
                              child: RSText(
                                "Download",
                                style: TStyle.f10_B.styleWith(
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  _launchURL(String url1) async {
    final Uri url = Uri.parse(url1);
    if (!await launchUrl(url)) {
      throw Exception('Could not launch $url');
    }
  }
}
