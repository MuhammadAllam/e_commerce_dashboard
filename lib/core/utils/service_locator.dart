import 'package:get_it/get_it.dart';

import '../../features/orders/data/repos/orders_repo_impl.dart';
import '../../features/orders/domain/repos/orders_repo.dart';
import '../repos/images_repo.dart';
import '../repos/images_repo_impl.dart';
import '../repos/products_repo.dart';
import '../repos/products_repo_impl.dart';
import '../services/cloud_database/database_service.dart';
import '../services/cloud_database/firestore_service.dart';
import '../services/cloud_file_storage/cloud_storage_service.dart';
import '../services/cloud_file_storage/supabase_bucket_service.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  getIt.registerSingleton<DatabaseService>(FirestoreService());
  getIt.registerSingleton<CloudStorageService>(SupabaseBucketService());
  getIt.registerSingleton<ProductsRepo>(
    ProductsRepoImpl(getIt<DatabaseService>()),
  );
  getIt.registerSingleton<ImagesRepo>(
    ImagesRepoImpl(getIt<CloudStorageService>()),
  );
  getIt.registerSingleton<OrdersRepo>(OrdersRepoImpl(getIt<DatabaseService>()));
}
