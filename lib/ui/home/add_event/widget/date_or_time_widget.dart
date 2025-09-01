import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';

class DateOrTimeWidget extends StatelessWidget {
  String iconDateOrTime;
  String eventDateOrTime;
  String chooseDateOrTime;
  VoidCallback onChooseDateOrTimeClicked;
 DateOrTimeWidget({super.key,
   required this.iconDateOrTime,
   required this.eventDateOrTime,
 required this.chooseDateOrTime,
   required this.onChooseDateOrTimeClicked
 });

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Row(
      children: [
        Image.asset(iconDateOrTime),
        SizedBox(width:width *0.04,),
        Text(eventDateOrTime,style: AppStyles.medium16Black,),
        Spacer(),
        TextButton(
            onPressed:(){
              onChooseDateOrTimeClicked();
            },
            child: Text(chooseDateOrTime,style: AppStyles.medium16Primary,))
      ],
    );
  }
}
