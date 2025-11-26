import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../helper_functions/helper_functions.dart';
import '../../helper_functions/navigation_helper.dart';
import '../../ui/dialogs/loading_dialog.dart';
import 'cloud_storage_service.dart';

class SupabaseBucketService extends CloudStorageService {
  @override
  Future<String> uploadFile(File file, String path) async {
    showLoadingDialog(msg: 'Uploading...', dismissible: false);
    final fileName = getUniqueFileName();

    await Supabase.instance.client.storage
        .from('products_images')
        .upload('$path/$fileName', file);

    var url = Supabase.instance.client.storage
        .from('products_images')
        .getPublicUrl('$path/$fileName');
    navigateBack();
    return url;
  }
}
