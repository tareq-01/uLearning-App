import 'package:flutter/material.dart';
import 'package:ulearning_app/core/cosntants/custom_elevated_button.dart';
import 'package:ulearning_app/core/cosntants/custom_text_field.dart';
import 'package:ulearning_app/core/cosntants/router.dart';
import 'package:ulearning_app/core/theme/colors.dart';
import 'package:ulearning_app/core/theme/strings.dart';
import 'package:ulearning_app/core/theme/styles.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        bottom: PreferredSize(
            preferredSize: Size.fromHeight(1),
            child: Container(
              color: AppColors.greyColor,
              height: 0.5,
            )),
        title: Text(Strings.login),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  loginButton("assets/images/google.png"),
                  SizedBox(
                    width: 24,
                  ),
                  loginButton("assets/images/apple.png"),
                  SizedBox(
                    width: 24,
                  ),
                  loginButton("assets/images/fb.png"),
                ],
              ),
              SizedBox(
                height: 12,
              ),
              Center(
                child: Text(
                  Strings.useEmail,
                  style: Styles().smalBodyTextRegular(AppColors.greyColor),
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Text(Strings.email),
              SizedBox(
                height: 8,
              ),
              CustomTextField(icons: Icons.email, hintText: Strings.email),
              SizedBox(
                height: 16,
              ),
              Text(Strings.password),
              SizedBox(
                height: 8,
              ),
              CustomTextField(icons: Icons.lock, hintText: Strings.password),
               SizedBox(
                height: 8,
              ),

              Text(Strings.forgotPassword,style: Styles().caption1TextMedium(AppColors.greyColor,).copyWith(decoration: TextDecoration.underline)),
            
            SizedBox(height: 60,),
            CustomElevatedButton(text: Strings.login, onTap: (){}),
            SizedBox(height: 12,),
            CustomElevatedButton(text: Strings.signUp, onTap: (){

              router.push("/signPage");
            },color: AppColors.whiteColor,
            bordrColor: AppColors.greyColor,
            buttonTextColor: AppColors.blackColor,
            
            ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget loginButton(String imagePath) {
  return SizedBox(
    height: 40,
    width: 40,
   
    child: InkWell(
      onTap: () {},
      child: Image.asset(
        imagePath,
        height: 30,
        width: 30,
        fit: BoxFit.cover,
      ),
    ),
  );
}
