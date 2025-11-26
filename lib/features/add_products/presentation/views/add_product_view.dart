import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/helper_functions/navigation_helper.dart';
import '../../../../core/repos/images_repo.dart';
import '../../../../core/repos/products_repo.dart';
import '../../../../core/ui/toast.dart';
import '../../../../core/utils/service_locator.dart';
import '../cubit/add_product_cubit.dart';
import '../cubit/add_product_state.dart';
import 'widgets/add_product_view_body.dart';

class AddProductView extends StatelessWidget {
  const AddProductView({super.key});

  static const String routeName = 'add_product';

  @override
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AddProductView'),
      ),
      body: BlocProvider(
        create: (context) => AddProductCubit(
          productsRepo: getIt<ProductsRepo>(),
          imagesRepo: getIt<ImagesRepo>(),
        ),
        child: Builder(
          builder: (context) => BlocConsumer<AddProductCubit, AddProductState>(
            listener: (context, state) {
              if (state is AddProductSuccess) {
                showSuccessToast(message: 'Product added successfully');
                navigateBack();
              } else if (state is AddProductFailure) {
                showErrorToast(message: state.message);
              }
            },
            builder: (context, state) => const AddProductViewBody(),
          ),
        ),
      ),
    );
  }
}
