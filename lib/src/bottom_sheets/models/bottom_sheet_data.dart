import 'package:flutter/material.dart';
import 'package:stacked_services/stacked_services.dart';

class BottomSheetData {
  BottomSheetData({
    required this.id,
    required String title,
    Icon? leadingIcon,
    IconData? icon,
    Widget? iconReplacement,
    String? subtitle,
    Color textColor = Colors.blue,
    Color subtitleColor = Colors.black,
    Color iconcolor = Colors.blue,
    bool centerTitle = false,
  }) {
    if (icon != null) {
      this.icon = Icon(icon, color: iconcolor);
    } else {
      if (iconReplacement != null) {
        this.iconReplacement = iconReplacement;
      } else {
        throw Exception(
          "Either icon or iconReplacement must be defined when calling BottomSheetData",
        );
      }
    }

    this.title = Text(
      title,
      style: Theme.of(
        StackedService.navigatorKey!.currentContext!,
      ).textTheme.bodyMedium!.copyWith(color: textColor),
      textAlign: (!centerTitle) ? TextAlign.left : null,
    );

    if (subtitle != null) {
      this.subtitle = Text(
        subtitle,
        style: Theme.of(
          StackedService.navigatorKey!.currentContext!,
        ).textTheme.titleLarge!.copyWith(color: subtitleColor),
        textAlign: (!centerTitle) ? TextAlign.left : null,
      );
    }

    if (leadingIcon != null) {
      this.leadingIcon = leadingIcon;
    }
  }
  int id;
  Icon? icon;
  Icon? leadingIcon;
  Widget? iconReplacement;
  late Text title;
  Text? subtitle;
  late Color subtitleColor;
  late bool centerTitle;
}
