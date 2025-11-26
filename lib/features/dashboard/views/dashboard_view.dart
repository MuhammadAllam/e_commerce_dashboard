import 'package:flutter/material.dart';

import '../../../core/helper_functions/navigation_helper.dart';
import '../../../core/ui/widgets/custom_button.dart';
import '../../add_products/presentation/views/add_product_view.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  static const String routeName = 'dashboard';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          spacing: 16,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomButton(
              text: 'Add Product',
              onPressed: () => navigateTo(AddProductView.routeName),
            ),
            CustomButton(
              text: 'View Orders',
              onPressed: () => navigateTo(AddProductView.routeName),
            ),
          ],
        ),
      ),
    );
  }
}
