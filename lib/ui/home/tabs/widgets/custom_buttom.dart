import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';

class CustomButtom extends StatelessWidget {
  VoidCallback onPressed;
  String text;
  TextStyle? textStyle;
  Color? backgroundColor;
  Color? borderColor;
  bool icon;
  Widget? iconWidget;
  MainAxisAlignment? mainAxisAlignment;
   CustomButtom({super.key,
     required this.onPressed,
     required this.text,
     this.backgroundColor=AppColors.primaryLight,
     this.textStyle,
     this.borderColor,
     this.icon=false,
     this.iconWidget,
     this.mainAxisAlignment=MainAxisAlignment.start
   });

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color:borderColor?? AppColors.primaryLight
          )
        ),
        padding: EdgeInsets.symmetric(
          vertical: height*0.02
        )
      ),
        onPressed: onPressed,
        child:icon?
            Row(
              mainAxisAlignment: mainAxisAlignment!,
              children: [
                iconWidget!,
                Padding(
                  padding:EdgeInsets.symmetric(horizontal: width*0.02),
                  child: Text(text,style:textStyle?? AppStyles.medium20White,),
                )
              ],
            ):
        Text(text,style:textStyle?? AppStyles.medium20White,)

    );
  }
}
