import 'package:flutter/material.dart';

import '../../../../../core/utils/colors.dart';
import '../../../../../core/utils/text_styles.dart';

class CustomCheckbox extends StatelessWidget {
  const CustomCheckbox({
    super.key,
    required this.title,
    required this.onChanged,
  });

  final String title;
  final void Function(bool value) onChanged;

  @override
  Widget build(BuildContext context) {
    bool isFeatured = false;
    return StatefulBuilder(
      builder: (context, setState) => CheckboxListTile(
        value: isFeatured,
        title: Text(
          title,
          style: bold13.copyWith(color: grey),
        ),
        onChanged: (value) {
          setState(() {
            isFeatured = !isFeatured;
            onChanged(isFeatured);
          });
        },
      ),
    );
  }
}
