import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/repos/images_repo.dart';
import '../../../../core/repos/products_repo.dart';
import '../../domain/entities/product_entity.dart';
import 'add_product_state.dart';

class AddProductCubit extends Cubit<AddProductState> {
  AddProductCubit({
    required this.productsRepo,
    required this.imagesRepo,
  }) : super(AddProductInitial());

  final ProductsRepo productsRepo;
  final ImagesRepo imagesRepo;

  Future<void> addProduct(ProductEntity product) async {
    emit(AddProductLoading());

    var uploadResult = await imagesRepo.uploadImage(product.image);

    uploadResult.fold(
      (failure) => emit(AddProductFailure(failure.message)),
      (url) async {
        product.imageUrl = url;
        var result = await productsRepo.addProduct(product);
        result.fold(
          (failure) => emit(AddProductFailure(failure.message)),
          (_) => emit(AddProductSuccess()),
        );
      },
    );
  }
}
