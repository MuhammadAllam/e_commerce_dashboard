import 'package:flutter/material.dart';

import '../../utils/global_context.dart';
import '../../utils/text_styles.dart';

void showLoadingDialog({
  String msg = 'Loading...',
  bool dismissible = true,
}) {
  showDialog(
    context: globalContext,
    barrierDismissible: dismissible,
    builder: (context) => _LoadingDialog(msg),
  );
}

class _LoadingDialog extends StatelessWidget {
  const _LoadingDialog(this.msg);

  final String msg;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          spacing: 16,
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            Text(msg, style: semiBold16),
          ],
        ),
      ),
    );
  }
}
