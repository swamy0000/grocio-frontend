import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';
import 'router.dart';

class GrocioApp extends StatelessWidget {
  const GrocioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Grocio',
      theme: AppTheme.lightTheme,
      routerConfig: AppRouter.router,
    );
  }
}