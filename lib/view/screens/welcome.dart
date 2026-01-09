
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ulearning_app/controller/u_learning_notifier.dart';
import 'package:ulearning_app/core/cosntants/custom_elevated_button.dart';
import 'package:ulearning_app/core/cosntants/router.dart';
import 'package:ulearning_app/core/theme/colors.dart';
import 'package:ulearning_app/core/theme/strings.dart';
import 'package:ulearning_app/view/screens/login_page.dart';
import 'package:ulearning_app/view/screens/widgets/on_boarding.dart';

// ignore: must_be_immutable
class WelcomePage extends ConsumerWidget {
   WelcomePage({super.key});

  
  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final notifier=ref.read(uLearningProvider.notifier);
    final provider=ref.watch(uLearningProvider);
    return SafeArea(
      top: false,
      child: Scaffold(
        bottomSheet: Padding(
          padding: const EdgeInsets.all( 20),
          child: CustomElevatedButton(text:provider.currentIndex <2?"Next":"Get Started", onTap: () { 
           notifier.next();
if(provider.currentIndex == 2){
router.push("/loginPage");
}
           },),
        ),
       backgroundColor: AppColors.whiteColor,
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Stack(        
            children: [
              PageView(
                onPageChanged:notifier.onPageChanged,
                controller:notifier. pageController,
                children: [
                AppOnBoardingPage(image: "assets/images/image1.png",title:  Strings.firstSeeLearning,  subTitle:  Strings.paper, controller:notifier. pageController,index: 0,),
                AppOnBoardingPage( image: "assets/images/image2.png",title:Strings.connect, subTitle:  Strings.keep, controller: notifier. pageController,index: 1,),
                AppOnBoardingPage(image: "assets/images/image1.png",title:  Strings.fascinated,  subTitle:  Strings.anywhere, controller:notifier. pageController,index: 2,),
                ],
              ), 
              Positioned(
              bottom: 100,
              left: 0,
              right: 0,
              child: Center(
                child: DotsIndicator(
                  dotsCount: 3,
                  position:provider.currentIndex.toDouble(),
                  decorator: DotsDecorator(
                    color: Colors.grey,
                    size: const Size.square(9.0),
                    activeSize: const Size(18.0, 9.0),
                    activeShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                ),  
              ),
                 )                   
            ],
          ),
        )
      ),
    );
  }
}