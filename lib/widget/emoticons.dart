import 'dart:math';
import 'package:studyville/widget/rs_t_i_b.dart';
import 'package:studyville/widget/styles/rs_style.dart';
import 'package:flutter/material.dart';

const errorFaces = [
  // '(･o･;)',
  // 'Σ(ಠ_ಠ)',
  // 'ಥ_ಥ',
  // '(˘･_･˘)',
  // '(；￣Д￣)',
  // '(･Д･。',
  "",
  "",
  "",
  "",
  "",
  "",
];

class EmoticonsView extends StatelessWidget {
  const EmoticonsView({super.key, required this.text, this.button});

  final String text;
  final Widget? button;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ListTile(
          title: RSText(
            errorFaces[Random().nextInt(6)],
            textAlign: TextAlign.center,
            style: TStyle.f16_B.style,
          ),
          subtitle: RSText(
            text,
            textAlign: TextAlign.center,
            style: TStyle.f16_B.style,
          ),
        ),
        button ?? Container(),
      ],
    );
  }
}
