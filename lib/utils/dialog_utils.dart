

import 'package:event/utils/app_colors.dart';
import 'package:flutter/material.dart';

import 'app_styles.dart';

class DialogUtils{
  static void showLoading({required BuildContext context,required String loadingText}){
    showDialog(
        context: context,
        builder: (context) => AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(
                  color: AppColors.primaryLight,
                ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(loadingText,style:AppStyles.medium16Black ,),
              )
            ],
          ),
        ),
    );
  }
  static void hideLoading({required BuildContext context}){
    Navigator.pop(context);
  }
  static void showMsg({
    required BuildContext context,
    required String msg,
    String? title,
    String? posActionName,
    Function? posAction ,
    String? negActionName,
    Function? negAction,
    bool barrierDismissible=true
  }){
    List<Widget>? actions=[];
    if(posActionName!=null){
      actions.add(TextButton(
          onPressed: (){
            Navigator.pop(context);
            posAction?.call();
          },
          child:Text(posActionName,style:AppStyles.medium16Black,) ));
      if(negActionName!=null){
        actions.add(TextButton(
            onPressed: (){
              Navigator.pop(context);
              negAction?.call();
            },
            child:Text(negActionName,style:AppStyles.medium16Black,) ));
      }
    }
   showDialog(
  barrierDismissible:barrierDismissible ,
       context: context,
       builder:(context) => AlertDialog(
         title:Text(title??'',style: AppStyles.bold14Black,) ,
         content:Text(msg,style: AppStyles.medium16Black,) ,
         actions: actions,
       ),);
  }
}