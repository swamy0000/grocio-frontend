import 'package:flutter/material.dart';
import 'package:grocio/app/providers_scope.dart';

import 'app/app.dart';
import 'app/app_initializer.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await AppInitializer.initialize();

  runApp(
    AppProvidersScope(
      child: const GrocioApp(),
    ),
  );
}