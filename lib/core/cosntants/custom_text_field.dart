import 'package:flutter/material.dart';
import 'package:ulearning_app/core/theme/colors.dart';
import 'package:ulearning_app/core/theme/styles.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField(
      {super.key,
      this.controller,
      required this.icons,
      required this.hintText});
  final TextEditingController? controller;
  final IconData icons;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
      prefixIcon: Icon(icons,color: AppColors.black26,),
      labelText: hintText,
      labelStyle: Styles().caption1TextMedium(AppColors.black45),
      border: OutlineInputBorder(
borderRadius: BorderRadius.circular(8)

      )),


      
    );
  }
}
