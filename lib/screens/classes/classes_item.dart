
import 'package:flutter/material.dart';

import '../../constant/rs_c.dart';
import '../../widget/rs_t_i_b.dart';
import '../../widget/styles/rs_style.dart';
import 'classes_controller.dart';
import 'classes_model.dart';

class ClassesItem extends StatelessWidget {
  final ClassDataModel post;
  final ClassController controller;

  const ClassesItem(
      {super.key,
      required this.post,
      required this.controller});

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
              child: "" == "j"
                  ? ClipRect(
                      child: Image.network(
                        "" ?? "",
                        height: 60,
                      ),
                    )
                  : ClipRect(
                      child: Image.asset(
                        'assets/images/blackboard.png',
                        height: 60,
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
                       color:  Colors.black),
                  ),
                )),
          ],
        ),
      ),
    );
  }
}
