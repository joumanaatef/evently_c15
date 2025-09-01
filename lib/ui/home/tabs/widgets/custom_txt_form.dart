import 'package:flutter/material.dart';

import '../../../../utils/app_colors.dart';
import '../../../../utils/app_styles.dart';
typedef onValidator=String? Function(String?)?;
class CustomTxtForm extends StatelessWidget {
  Color colorBorderSide;
  String? hintText;
  TextStyle? hintStyle;
  String? labelText;
  TextStyle? labelStyle;
  Widget? prefixIcon;
  Widget? suffixIcon;
  onValidator validator;
  TextEditingController controller;
  TextInputType? keyboardType;
  bool obscureText;
  int? maxLines;
  CustomTxtForm({super.key,
    this.colorBorderSide=AppColors.grayColor,
    this.hintText,
    this.hintStyle,
    this.labelText,
    this.labelStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    required this.controller,
    this.keyboardType=TextInputType.text,
    this.obscureText=false,
    this.maxLines
  });

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return TextFormField(
      maxLines:maxLines ??1,
      decoration: InputDecoration(
        enabledBorder: builtDecorationBorder(colorBorderSide: colorBorderSide),
        focusedBorder: builtDecorationBorder(colorBorderSide: colorBorderSide),
        errorBorder: builtDecorationBorder(colorBorderSide:AppColors.redColor),
        focusedErrorBorder: builtDecorationBorder(colorBorderSide:AppColors.redColor),

        hintText:hintText,
        hintStyle:hintStyle?? AppStyles.medium16Gray,
     labelText:labelText ,
        labelStyle:labelStyle?? AppStyles.medium16Gray,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon
      ),
      validator:validator,
      controller:controller ,
      keyboardType: keyboardType,
      obscureText:obscureText,
    );
  }
  OutlineInputBorder builtDecorationBorder({required colorBorderSide}){
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide:BorderSide(
            color:colorBorderSide,
            width: 1
        )
    );
  }
}
