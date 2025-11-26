import 'package:dartz/dartz.dart';

import '../../features/add_products/data/models/product_model.dart';
import '../../features/add_products/domain/entities/product_entity.dart';
import '../errors/failures.dart';
import '../services/cloud_database/database_service.dart';
import '../utils/end_points.dart';
import 'products_repo.dart';

class ProductsRepoImpl implements ProductsRepo {
  final DatabaseService databaseService;

  ProductsRepoImpl(this.databaseService);

  @override
  Future<Either<Failure, void>> addProduct(ProductEntity product) async {
    try {
      await databaseService.addData(
        path: EndPoints.products,
        data: ProductModel.fromEntity(product).toJson(),
      );

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure('Failed to add product'));
    }
  }
}
