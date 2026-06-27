import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/constants/app_constants.dart';
import '../providers/auth_provider.dart';
import '../widgets/common/app_logo.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(_initialize);
  }

  Future<void> _initialize() async {
    final provider = context.read<AuthProvider>();

    await provider.restoreSession();

    await Future.delayed(
      AppConstants.splashDuration,
    );

    if (!mounted) return;

    if (provider.isAuthenticated) {
      context.go(AppRoutes.main);
    } else {
      context.go(AppRoutes.phone);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Center(
          child: AppLogo(
            showTagline: true,
            logoSize: 90,
          ),
        ),
      ),
    );
  }
}