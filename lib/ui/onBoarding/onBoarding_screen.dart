import 'package:event/model/on_boarding_data.dart';
import 'package:event/ui/onBoarding/widget/dot_indicator.dart';
import 'package:event/ui/onBoarding/widget/onBoarding_page.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_routes.dart';
import 'package:flutter/material.dart';

class OnBoardingScreen extends StatefulWidget {
   OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  PageController pageController=PageController();
  int currentIndex=0;
  @override
  void initState() {
    pageController.addListener(() {
      currentIndex= pageController.page!.toInt()??0;
      setState(() {

      });
    },);
  }
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
        Image.asset(AppAssets.eventlyHeader),
            SizedBox(height:height*0.03,),
            Expanded(
                child:PageView.builder(itemBuilder:(context, index) => OnBoardingPage(onBoardingData: OnBoardingData.onBoardingData[index]),
                  itemCount: OnBoardingData.onBoardingData.length,
                  controller: pageController,
                ) ),
            Stack(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    currentIndex!=0?
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            side: BorderSide(width:1,color: AppColors.primaryLight) ,
                            shape: CircleBorder(side: BorderSide(style: BorderStyle.none)
                            )
                        ),
                        onPressed:currentIndex!=0?() {
                          pageController.animateToPage(
                              currentIndex-1,
                              duration: Duration(milliseconds: 500),
                              curve: Curves.easeIn);
                        }:null,
                        child:Icon(Icons.arrow_back,color: AppColors.primaryLight)):SizedBox(),
                    Row(
                      children:
                        List.generate(OnBoardingData.onBoardingData.length,(index) =>
                            DotIndicator(isActive: index==currentIndex)),
                    ),
                    ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            side: BorderSide(width:1,color: AppColors.primaryLight) ,
                            shape: CircleBorder(side: BorderSide(style: BorderStyle.none)
                            )
                        ),
    onPressed:() {
      if (currentIndex < OnBoardingData.onBoardingData.length - 1) {
        pageController.animateToPage(
            currentIndex + 1,
            duration: Duration(milliseconds: 500),
            curve: Curves.easeIn);
      }
      else{
        Navigator.pushNamed(context, AppRoutes.loginRouteName);
      }},
                        child:Icon(Icons.arrow_forward,color: AppColors.primaryLight)),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
