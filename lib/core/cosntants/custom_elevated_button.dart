import 'package:flutter/material.dart';
import 'package:ulearning_app/core/theme/colors.dart';
import 'package:ulearning_app/core/theme/styles.dart';

// ignore: must_be_immutable
class CustomElevatedButton extends StatelessWidget {
  CustomElevatedButton(
      {super.key,
      required this.text,
      required this.onTap,
      this.bordrColor=AppColors.blueColor,
      this.color = AppColors.blueColor,  this.buttonTextColor=AppColors.whiteColor,
      
      
      });
  final String text;
  final Color? color;
  final VoidCallback onTap;
final Color bordrColor,buttonTextColor;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 40,
        width: double.infinity,
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(8),
            
            border:Border.all(width: 1,color:bordrColor)
            ),
        child: Center(
            child: Text(
          text,
          style: Styles().smalBodyTextMedium(buttonTextColor),
        )),
      ),
    );
  }
}
