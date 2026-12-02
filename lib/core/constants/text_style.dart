import 'package:flutter/material.dart';
import 'package:crash_pilot_demo/core/constants/custom_color.dart';

TextStyle appTextStyle(
  BuildContext context, {
  double fontSize = 14,
  FontWeight fontWeight = FontWeight.w400,
  Color? color,
}) {
  return TextStyle(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color ?? CustomColor.textPrimary,
  );
}

TextStyle textStyle14(
  BuildContext context, {
  FontWeight fontWeight = FontWeight.w400,
  Color? color,
}) =>
    appTextStyle(
      context,
      fontSize: 14,
      fontWeight: fontWeight,
      color: color,
    );

TextStyle textStyle16(
  BuildContext context, {
  FontWeight fontWeight = FontWeight.w600,
  Color? color,
}) =>
    appTextStyle(
      context,
      fontSize: 16,
      fontWeight: fontWeight,
      color: color,
    );
