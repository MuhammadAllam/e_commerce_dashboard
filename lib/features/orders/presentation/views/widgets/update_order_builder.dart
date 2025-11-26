import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helper_functions/snack_bar.dart';
import '../../../../../core/ui/widgets/custom_progress_hud.dart';
import '../../manger/update_order/update_order_cubit.dart';

class UpdateOrderBuilder extends StatelessWidget {
  const UpdateOrderBuilder({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateOrderCubit, UpdateOrderState>(
      listener: (context, state) {
        if (state is UpdateOrderSuccess) {
          showSnackBar(context, 'Order updated successfully');
        }
        if (state is UpdateOrderFailure) {
          showSnackBar(context, state.errMessage);
        }
      },
      builder: (context, state) => CustomProgressHUD(
        isLoading: state is UpdateOrderLoading,
        child: child,
      ),
    );
  }
}
