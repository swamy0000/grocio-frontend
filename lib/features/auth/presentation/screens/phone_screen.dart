import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/app/app_routes.dart';
import 'package:grocio/features/auth/presentation/utils/auth_snackbar.dart';
import 'package:grocio/features/auth/presentation/utils/auth_validator.dart';
import 'package:grocio/features/auth/presentation/widgets/common/auth_layout.dart';
import 'package:grocio/shared/widgets/inputs/app_phone_field.dart';
import 'package:provider/provider.dart';

import '../../../../core/widgets/buttons/premium_button.dart';
import '../providers/auth_provider.dart';
import '../widgets/common/auth_header.dart';

class PhoneScreen extends StatefulWidget {
  const PhoneScreen({super.key});

  @override
  State<PhoneScreen> createState() => _PhoneScreenState();
}

class _PhoneScreenState extends State<PhoneScreen> {
  final _phoneController = TextEditingController();

  String? _error;

  bool get _isValid => _phoneController.text.trim().length == 10;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _continue() async {
    FocusScope.of(context).unfocus();

    final error = AuthValidator.validatePhone(_phoneController.text);

    if (error != null) {
      setState(() => _error = error);
      return;
    }

    final provider = context.read<AuthProvider>();

    final response = await provider.checkPhone(_phoneController.text.trim());

    if (!mounted) return;

    if (response == null) {
      AuthSnackbar.error(
        context,
        provider.errorMessage ?? "Unable to verify phone number",
      );
      return;
    }

    if (response.exists) {
      context.push(AppRoutes.login, extra: _phoneController.text.trim());
    } else {
      context.push(AppRoutes.register, extra: _phoneController.text.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (_, provider, __) {
        return AuthLayout(
          header: const AuthHeader(
            title: "Welcome 👋",
            subtitle: "Enter your mobile number",
          ),

          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AppPhoneField(
                controller: _phoneController,
                enabled: !provider.isLoading,
                errorText: _error,
                onChanged: (_) {
                  setState(() {
                    _error = null;
                  });
                },
              ),

              const SizedBox(height: 28),

              PremiumButton(
                text: "Continue",
                loading: provider.isLoading,
                onPressed: _isValid ? _continue : null,
              ),
            ],
          ),
        );
      },
    );
  }
}
