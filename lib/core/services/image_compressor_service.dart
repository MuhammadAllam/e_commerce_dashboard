import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

import '../helper_functions/navigation_helper.dart';
import '../ui/dialogs/loading_dialog.dart';

class ImageCompressorService {
  ImageCompressorService._();

  static Future<File> compress(File image) async {
    showLoadingDialog(msg: 'Compressing image...', dismissible: false);
    var result = await compute(_compressImageInIsolate, image.path);
    closeDialog();
    return File(result);
  }

  static String _compressImageInIsolate(String path) {
    final file = File(path);
    final bytes = file.readAsBytesSync();

    final image = img.decodeImage(bytes)!;
    final resized = img.copyResize(image, width: 800);

    final compressed = img.encodeJpg(resized, quality: 70);
    file.writeAsBytesSync(compressed);

    return file.path;
  }
}
