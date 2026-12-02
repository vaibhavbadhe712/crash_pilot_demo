import 'package:flutter/material.dart';
import 'package:crash_pilot_demo/core/constants/custom_color.dart';
import 'package:crash_pilot_demo/core/constants/text_style.dart';

/// Shared alert dialog following design system tokens.
Future<void> showCustomAlertDialog(
  BuildContext context, {
  required String title,
  required String content,
  required VoidCallback onConfirm,
  String confirmLabel = 'Confirm',
}) {
  return showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      backgroundColor: CustomColor.surface,
      title: Text(title, style: textStyle16(ctx)),
      content: Text(content, style: textStyle14(ctx, color: CustomColor.textSecondary)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: Text('Cancel', style: textStyle14(ctx, color: CustomColor.textSecondary)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: CustomColor.primary),
          onPressed: () {
            Navigator.of(ctx).pop();
            onConfirm();
          },
          child: Text(confirmLabel, style: textStyle14(ctx, color: CustomColor.surface)),
        ),
      ],
    ),
  );
}
