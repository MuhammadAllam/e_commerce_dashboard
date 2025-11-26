import 'dart:io';

import 'package:dartz/dartz.dart';

import '../errors/failures.dart';
import '../services/cloud_file_storage/cloud_storage_service.dart';
import '../services/image_compressor_service.dart';
import '../utils/end_points.dart';
import 'images_repo.dart';

class ImagesRepoImpl extends ImagesRepo {
  final CloudStorageService cloudStorageService;

  ImagesRepoImpl(this.cloudStorageService);

  @override
  Future<Either<Failure, String>> uploadImage(File image) async {
    try {
      var compressedImage = await ImageCompressorService.compress(image);
      String url = await cloudStorageService.uploadFile(
        compressedImage,
        EndPoints.images,
      );
      return right(url);
    } on Exception catch (_) {
      return left(ServerFailure('Failed to upload image'));
    }
  }
}
