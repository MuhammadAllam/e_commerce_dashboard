import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';

void showSuccessToast({
  required String message,
  String? description,
  Duration? duration = const Duration(seconds: 3),
}) {
  _buildToast(
    const Icon(Icons.check_circle, color: Colors.white, size: 22),
    message,
    description,
    Colors.green,
    duration,
  );
}

void showWarningToast({
  required String message,
  String? description,
  Duration? duration = const Duration(seconds: 3),
}) {
  _buildToast(
    const Icon(Icons.warning, color: Colors.white, size: 22),
    message,
    description,
    const Color(0xffFF9800),
    duration,
  );
}

void showErrorToast({
  required String message,
  String? description,
  Duration? duration = const Duration(seconds: 3),
}) {
  _buildToast(
    const Icon(Icons.error, color: Colors.white, size: 22),
    message,
    description,
    Colors.red,
    duration,
  );
}

void _buildToast(
  Widget leadingIcon,
  String message,
  String? description,
  Color backgroundColor,
  Duration? duration,
) {
  toastification.show(
    title: Text(
      message,
      style: const TextStyle(color: Colors.white),
    ),
    description: description == null ? null : Text(description),
    backgroundColor: backgroundColor,
    autoCloseDuration: duration,
    icon: leadingIcon,
    primaryColor: Colors.white,
    closeButton: ToastCloseButton(
      buttonBuilder: (context, onClose) => IconButton(
        onPressed: onClose,
        icon: const Icon(
          Icons.close,
          color: Colors.white,
          size: 16,
        ),
      ),
    ),
  );
}
