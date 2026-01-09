import 'package:flutter/material.dart';
import 'package:ulearning_app/core/theme/colors.dart';
import 'package:ulearning_app/core/theme/styles.dart';

// ignore: must_be_immutable
class AppOnBoardingPage extends StatelessWidget {
  AppOnBoardingPage(
      {super.key,
      this.image,
      this.title,
      this.subTitle,
      required this.controller,
      required this.index,
      this.subTitleStyle,
      this.titleStyle});
  String? image;
  String? title;
  String? subTitle;
  TextStyle? titleStyle, subTitleStyle;
  int index;
  PageController controller;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(
          image ?? "",
          fit: BoxFit.fill,
          height: 400,
          width: 400,
        ),
        Text(title ?? "",
            style: Styles().h1TextStyleBold(AppColors.blackColor)),
        SizedBox(
          height: 10,
        ),
        Text(subTitle ?? "",
            style: Styles().smalBodyTextMedium(AppColors.blackColor)),
      ],
    );
  }
}
