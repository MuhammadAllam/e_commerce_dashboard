import 'dart:io';

import 'package:path_provider/path_provider.dart';

String getUniqueFileName() {
  final timestamp = DateTime.now().millisecondsSinceEpoch;
  final random = DateTime.now().microsecondsSinceEpoch.remainder(100000);
  return '${timestamp}_$random';
}

Future<File> getCopyOf(File file) async {
  var tempDir = await getTemporaryDirectory();
  var targetPath =
      '${tempDir.path}/${DateTime.now().millisecondsSinceEpoch}_${file.uri.pathSegments.last}';
  return await file.copy(targetPath);
}
