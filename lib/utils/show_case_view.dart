import 'package:flutter/material.dart';
import 'package:hiraan/utils/theme/colors.dart';
import 'package:showcaseview/showcaseview.dart';

class ShowCaseView extends StatelessWidget {
  const ShowCaseView({
    super.key,
    required this.globalKey,
    required this.title,
    required this.description,
    required this.child,
    this.showArrow = true,
    this.titleTextStyle,
    this.descTextStyle,
    this.overlayOpacity = 0.8,
  });

  final GlobalKey globalKey;
  final String title;
  final String description;
  final Widget child;

  // خيارات إضافية للتجميل
  final bool showArrow;
  final TextStyle? titleTextStyle;
  final TextStyle? descTextStyle;
  final double overlayOpacity;

  @override
  Widget build(BuildContext context) {
    return Showcase(
      key: globalKey,
      title: title,
      description: description,
      showArrow: showArrow,
      titleTextStyle: titleTextStyle ?? Theme.of(context).textTheme.titleLarge!.copyWith(color: primaryColor),
      descTextStyle: descTextStyle ?? Theme.of(context).textTheme.bodyMedium,
      overlayOpacity: overlayOpacity,
      child: child,
    );
  }
}
