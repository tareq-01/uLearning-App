import 'package:flutter/material.dart';
import 'package:ulearning_app/core/cosntants/custom_elevated_button.dart';
import 'package:ulearning_app/core/cosntants/custom_text_field.dart';
import 'package:ulearning_app/core/theme/colors.dart';
import 'package:ulearning_app/core/theme/strings.dart';
import 'package:ulearning_app/core/theme/styles.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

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
        title: Text(Strings.signUp),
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
              Center(
                child: Text(
                  Strings.details,
                  style: Styles().smalBodyTextRegular(AppColors.greyColor),
                ),
              ),
              SizedBox(
                height: 16,
              ),
              Text(Strings.userName),
              SizedBox(
                height: 8,
              ),
              CustomTextField(icons: Icons.email, hintText: Strings.enterName),
              SizedBox(
                height: 16,
              ),
              Text(Strings.email),
              SizedBox(
                height: 8,
              ),
              CustomTextField(icons: Icons.lock, hintText: Strings.enterEmail),
             
              SizedBox(
                height: 16,
              ),
              Text(Strings.password),
              SizedBox(
                height: 8,
              ),
              CustomTextField(icons: Icons.lock, hintText: Strings.enterPass),
              SizedBox(
                height: 16,
              ),
              Text(Strings.confirmPassword),
              SizedBox(
                height: 8,
              ),
              CustomTextField(
                  icons: Icons.lock, hintText: Strings.confirmPassword),
              SizedBox(
                height: 8,
              ),
              Text(Strings.creatingAccount,
                  style: Styles()
                      .caption1TextMedium(
                        AppColors.greyColor,
                      )
                      ),
              SizedBox(
                height: 60,
              ),
              CustomElevatedButton(text: Strings.signUp, onTap: () {}),
              SizedBox(
                height: 12,
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}

// Widget loginButton(String imagePath) {
//   return SizedBox(
//     height: 40,
//     width: 40,
//     child: InkWell(
//       onTap: () {},
//       child: Image.asset(
//         imagePath,
//         height: 30,
//         width: 30,
//         fit: BoxFit.cover,
//       ),
//     ),
//   );
// }
