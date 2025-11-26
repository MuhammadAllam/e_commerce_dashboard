import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:skeletonizer/skeletonizer.dart';

class PickImageWidget extends StatefulWidget {
  const PickImageWidget({
    super.key,
    required this.onPicked,
  });

  final ValueChanged<File?> onPicked;

  @override
  State<PickImageWidget> createState() => _PickImageWidgetState();
}

class _PickImageWidgetState extends State<PickImageWidget> {
  bool isLoading = false;
  File? image;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
      child: GestureDetector(
        onTap: () async {
          setState(() => isLoading = true);

          await _pickImage();

          setState(() => isLoading = false);
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[200],
            borderRadius: BorderRadius.circular(16),
          ),
          child: image != null
              ? ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.file(
                    image!,
                    fit: BoxFit.cover,
                  ),
                )
              : const Icon(
                  Icons.image_outlined,
                  size: 40,
                  color: Colors.grey,
                ),
        ),
      ),
    );
  }

  Future<void> _pickImage() async {
    var pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      var file = File(pickedFile.path);
      widget.onPicked(file);
      image = file;
    }
  }
}
