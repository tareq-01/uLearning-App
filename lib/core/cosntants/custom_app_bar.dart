import 'package:flutter/material.dart';
import 'package:ulearning_app/core/theme/colors.dart';
import 'package:ulearning_app/core/theme/styles.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key,required this.title, this.onPressed});

  final  String title;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return AppBar(
centerTitle: true,
elevation: 0,
title:Text(title,style: Styles().largeBodyTextRegular(AppColors.blackColor),) ,
leading: IconButton(onPressed: onPressed, icon: Icon(Icons.arrow_back),),
    );
  }
}