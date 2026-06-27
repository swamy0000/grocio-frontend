import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers.dart';
import 'repositories.dart';

class AppProvidersScope extends StatelessWidget {
  const AppProvidersScope({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ...AppRepositories.providers,
        ...AppProviders.providers,
      ],
      child: child,
    );
  }
}