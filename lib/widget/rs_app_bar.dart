import 'package:studyville/widget/styles/rs_style.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../constant/rs_c.dart';
import 'rs_t_i_b.dart';

class CbtAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size preferredSize;
  String title;
  String? subTitle;
  List<Widget> actionButtons;
  PreferredSizeWidget? bottom;
  bool visible;
  VoidCallback onBackData;
  Widget? titleWidget;

  CbtAppBar({
    required this.title,
    this.subTitle,
    this.titleWidget,
    this.bottom,
    this.actionButtons = const <Widget>[],
    this.visible = true,
    required this.onBackData,
    Key? key,
  })  : preferredSize = Size.fromHeight(
    kToolbarHeight + (bottom?.preferredSize.height ?? 0),
  ),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!visible) {
      return AppBar(toolbarHeight: 0);
    }
    return AppBar(
        bottom: bottom,
        // leadingWidth: kToolbarHeight - 10,
        elevation: 3,
        centerTitle: true,
        leadingWidth: 100,
        leading: Row(children: [
          const SizedBox(width: 22),
          InkWell(
              onTap: () => Get.back(),
              child: Container(
                  height: 48,
                  width: 48,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white),
                  child:  Icon(Icons.arrow_back,
                      color: RSColor.primary, size: 32)))
        ]),
        // title: subTitle == null
        //     ? Row(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   mainAxisAlignment: MainAxisAlignment.start,
        //   children: [
        //     RSText(title,
        //         style: TStyle.f16_B.styleWith(
        //             color: RSColor
        //                 .fontColor /*,fontWeight: FontWeight.w900*/)),
        //   ],
        // )
        //     : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        //   RSText(title, style: TStyle.f16_B.style),
        //   RSText(subTitle!,
        //       style: TStyle.f12_B.styleWith(color: RSColor.white))
        // ]),
        title: titleWidget ??
            (subTitle == null
                ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                RSText(title,
                    style: TStyle.f16_B.styleWith(color: RSColor.fontColor)),
              ],
            )
                : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RSText(title, style: TStyle.f16_B.style),
                RSText(subTitle!,
                    style: TStyle.f12_B.styleWith(color: RSColor.white))
              ],
            )),
        actions: actionButtons);
  }
}

class CbtAppBarTab extends StatelessWidget implements PreferredSizeWidget {
  @override
  final Size preferredSize;
  String title;
  String? subTitle;
  List<Widget> actionButtons;
  PreferredSizeWidget? bottom;
  bool visible;

  CbtAppBarTab({
    required this.title,
    this.subTitle,
    this.bottom,
    this.actionButtons = const <Widget>[],
    this.visible = true,
    Key? key,
  })  : preferredSize = Size.fromHeight(
    kToolbarHeight + (bottom?.preferredSize.height ?? 0),
  ),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!visible) {
      return AppBar(toolbarHeight: 0);
    }
    return AppBar(
      bottom: bottom,
      leadingWidth: kToolbarHeight - 10,
      elevation: 3,
      backgroundColor: Colors.teal,
      // flexibleSpace: Container(
      //     decoration: BoxDecoration(
      //         gradient: LinearGradient(
      //             begin: Alignment.topCenter, end: Alignment.bottomCenter,
      //             colors: <Color>[primaryColor, cyanColor]))),
      title: subTitle == null
          ? RSText(
        title,
        style: TStyle.f16_B.styleWith(color: RSColor.white),
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RSText(
            title,
            style: TStyle.f16_B.styleWith(color: RSColor.white),
          ),
          RSText(
            title,
            style: TStyle.f12_B.styleWith(color: RSColor.white),
          )
        ],
      ),
      actions: actionButtons,
    );
  }
}

class CustomAppbar extends StatelessWidget implements PreferredSizeWidget{
  final Size preferredSize;
  PreferredSizeWidget? bottom;
  CustomAppbar({super.key}) : preferredSize = Size.fromHeight(
      kToolbarHeight + (0));


  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18.0),
      child: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Color(0xffF5FFF7),
        title:
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height:55,
              width: 55,
              child: Image.asset("assets/cbt_icons/Frame133.png"),
            ),

            Container(
              width: 70,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 30,
                    width: 30.21,
                    child:Icon(Icons.headset_mic_outlined,color: Color(0xff006D62),),
                  ),
                  Container(
                    height: 18.8,
                    width: 5.37,
                    child:Icon(Icons.more_vert,color: Color(0xff006D62),),
                  ),
                ],
              ),
            ),


          ],
        ),
      ),
    );
  }

}


@immutable
class CbtAppBarCBT extends StatelessWidget implements PreferredSizeWidget {
  @override
  final Size preferredSize;
  Widget title;
  Widget? subTitle;
  List<Widget> actionButtons;
  PreferredSizeWidget? bottom;
  bool visible;

  CbtAppBarCBT({
    required this.title,
    this.subTitle,
    this.bottom,
    this.actionButtons = const <Widget>[],
    this.visible = true,
    super.key,
  })  : preferredSize = Size.fromHeight(
    kToolbarHeight + (bottom?.preferredSize.height ?? 0),
  );

  @override
  Widget build(BuildContext context) {
    if (!visible) {
      return AppBar(toolbarHeight: 0);
    }
    return AppBar(
      bottom: bottom,
      iconTheme: const IconThemeData(
        color: Colors.black, //change your color here
      ),
      leadingWidth: kToolbarHeight - 10,
      elevation: 3,
      backgroundColor: Colors.white,
      title:
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          title,
          // subTitle!
        ],
      ),
      actions: actionButtons,
    );
  }
}
