import 'package:flutter/material.dart';

void showSnackBar(
  BuildContext context,
  String message, {
  Color? backgroundColor,
  Duration? duration,
}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
      duration: duration ?? const Duration(milliseconds: 1500),
    ),
  );
}
