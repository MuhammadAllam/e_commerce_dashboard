import 'package:flutter/material.dart';

class CustomProgressHUD extends StatelessWidget {
  final Widget child;
  final bool isLoading;

  const CustomProgressHUD({
    super.key,
    required this.child,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        if (isLoading)
          Container(
            color: Colors.black.withValues(alpha: 0.3),
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          ),
      ],
    );
  }
}
