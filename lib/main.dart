import 'package:flutter/material.dart';

import 'app.dart';
import 'core/services/cloud_database_service.dart';
import 'core/utils/service_locator.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await CloudDatabaseService.init();
  setupServiceLocator();

  runApp(const MainApp());
}
