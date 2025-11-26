import 'package:flutter/material.dart';

import '../../features/add_products/presentation/views/add_product_view.dart';
import '../../features/dashboard/views/dashboard_view.dart';

Route<MaterialPageRoute<Widget>> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case DashboardView.routeName:
      return _x(const DashboardView());
    case AddProductView.routeName:
      return _x(const AddProductView());
    default:
      return MaterialPageRoute(
        builder: (_) => Scaffold(
          body: Center(
            child: Text('No route defined for ${settings.name}'),
          ),
        ),
      );
  }
}

Route<MaterialPageRoute<Widget>> _x(Widget screen) {
  return MaterialPageRoute(builder: (_) => screen);
}
