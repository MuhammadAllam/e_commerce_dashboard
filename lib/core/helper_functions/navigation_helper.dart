import 'package:flutter/widgets.dart';

import '../utils/global_context.dart';

void navigateTo(String routeName) {
  Navigator.pushNamed(globalContext, routeName);
}

void navigateReplace(String routeName) {
  Navigator.pushReplacementNamed(globalContext, routeName);
}

void navigateBack() => Navigator.pop(globalContext);
void closeDialog() => Navigator.pop(globalContext);
