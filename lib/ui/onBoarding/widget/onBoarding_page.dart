import 'package:event/model/on_boarding_data.dart';
import 'package:event/utils/app_assets.dart';
import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';

import '../../../utils/app_colors.dart';

class OnBoardingPage extends StatelessWidget {
  const OnBoardingPage({super.key,required this.onBoardingData});
final OnBoardingData onBoardingData;
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.asset(onBoardingData.imgPath),
        SizedBox(height:height*0.01),
       Text(onBoardingData.title,style: AppStyles.bold18Primary),
        SizedBox(height:height*0.01,),
        Text(onBoardingData.description,style: AppStyles.medium13Black,),
      ],
    );
  }
}
