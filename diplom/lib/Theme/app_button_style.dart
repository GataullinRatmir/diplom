import 'package:diplom/Theme/app_text_style.dart';
import 'package:flutter/material.dart';

abstract class ApppButtonStyle {
  static final ButtonStyle linkButtonStyle = ButtonStyle(
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder()),
    foregroundColor: WidgetStateProperty.all(Colors.blue),
    textStyle: WidgetStateProperty.all(
      AppTextStyle.authTextLinkButtonStyle),);

  static final ButtonStyle loginButtonStyle = ButtonStyle(
    padding: WidgetStateProperty.all(
      EdgeInsetsGeometry.symmetric(
        horizontal: 15.0,
        vertical: 8.0,
      )),
    shape: WidgetStateProperty.all(
      RoundedRectangleBorder()),
    backgroundColor: WidgetStateProperty.all(Colors.blue),
    foregroundColor: WidgetStateProperty.all(Colors.white), 
    textStyle: WidgetStateProperty.all(
      AppTextStyle.authTextLoginButtonStyle),);
     
    


}