import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';

class EventTabItems extends StatelessWidget {
  bool isSelected;
  String eventName;
  Color? borderColor;
  Color selectedBgColor;
  TextStyle selectedTextStyle;
  TextStyle unSelectedTextStyle;
   EventTabItems({super.key,
     required this.isSelected,
     required this.eventName,
     this.borderColor,
     required this.selectedBgColor,
     required this.selectedTextStyle,
     required this.unSelectedTextStyle
   });

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Container(
   margin: EdgeInsets.symmetric(
     horizontal: width*0.02
   ),
      padding: EdgeInsets.symmetric(
          horizontal: width*0.02,
        vertical: height*0.002
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(46),
        border: Border.all(
          color:borderColor?? Theme.of(context).focusColor,
          width: 2
        ),
        color:isSelected?selectedBgColor:Colors.transparent
      ),
      child:Text(eventName,style:isSelected?selectedTextStyle:
  unSelectedTextStyle,)
    );
  }
}
