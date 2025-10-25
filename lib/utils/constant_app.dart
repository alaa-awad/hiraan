import 'dart:io';
import 'package:animated_snack_bar/animated_snack_bar.dart';
import 'package:flutter/material.dart';
import 'theme/colors.dart';

class ConstantApp {

  static String them = "Light";
  static String language = "en";
  static bool showClarification = true;
  static bool playSound = true;
  static const String your_api_key = "AIzaSyCQpTF5RFi8l8RdHt2Fspa2MI89nCVvi0w";
  static String pathDataBase = "";



  static bool isTab(BuildContext context) {
    if (!Platform.isWindows && MediaQuery.of(context).size.width <= 800) {
      return true;
    }
    return false;
  }

  static double getWidth(BuildContext context) {
    return MediaQuery.sizeOf(context).width;
  }

  static double getHeight(BuildContext context) {
    return MediaQuery.sizeOf(context).height;
  }

  static double getTextSize(BuildContext context) {
    var width = MediaQuery.sizeOf(context).width;
    var height = MediaQuery.sizeOf(context).height;
    return ConstantApp.isTab(context)
        ? MediaQuery.sizeOf(context).height / MediaQuery.sizeOf(context).width
        : height > width
            ? height / width
            : MediaQuery.sizeOf(context).width /
                (MediaQuery.sizeOf(context).height * 1.2);
  }

  static TextStyle getTextStyle({
    required BuildContext context,
    Color? color,
    double size = 10,
    FontWeight fontWeight = FontWeight.normal,
  }) {
    return TextStyle(
      color: color ?? textColor,
      fontSize: getTextSize(context) * size,
      fontFamily: "Dubai",
      fontWeight: fontWeight,
      decorationColor: primaryColor,
    );
  }


  static void showSnakeBarSuccess(BuildContext context, String contentText) {
    AnimatedSnackBar.material(
      contentText,
      borderRadius: const BorderRadius.all(Radius.circular(10)),
      desktopSnackBarPosition: DesktopSnackBarPosition.topCenter,
      type: AnimatedSnackBarType.success,
      duration: const Duration(milliseconds: 2000),
    ).show(
      context,
    );
  }

  static void showSnakeBarError(BuildContext context, String contentText) {
    AnimatedSnackBar.material(contentText,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        desktopSnackBarPosition: DesktopSnackBarPosition.topCenter,
        type: AnimatedSnackBarType.error,
        duration: const Duration(milliseconds: 4000),
        snackBarStrategy: RemoveSnackBarStrategy())
        .show(
      context,
    );
  }

  static void showSnakeBarWarning(BuildContext context, String contentText) {
    AnimatedSnackBar.material(contentText,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        desktopSnackBarPosition: DesktopSnackBarPosition.topCenter,
        type: AnimatedSnackBarType.warning,
        duration: const Duration(milliseconds: 2000),
        snackBarStrategy: RemoveSnackBarStrategy())
        .show(
      context,
    );
  }

  static void showSnakeBarInfo(BuildContext context, String contentText) {
    AnimatedSnackBar.material(contentText,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
        desktopSnackBarPosition: DesktopSnackBarPosition.topCenter,
        type: AnimatedSnackBarType.info,
        duration: const Duration(milliseconds: 5000),
        snackBarStrategy: RemoveSnackBarStrategy())
        .show(
      context,
    );
  }



}
