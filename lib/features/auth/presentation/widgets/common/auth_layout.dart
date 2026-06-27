import 'package:flutter/material.dart';

import 'app_logo.dart';
import 'auth_back_button.dart';
import 'auth_footer.dart';
import 'auth_scaffold.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.header,
    required this.body,
    this.footer = const AuthFooter(),
    this.showBackButton = false,
    this.showLogo = true,
  });

  final Widget header;
  final Widget body;
  final Widget footer;
  final bool showBackButton;
  final bool showLogo;

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      child: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.stretch,
                  children: [

                    if (showBackButton)
                      const AuthBackButton(),

                    const SizedBox(height: 12),

                    if (showLogo)
                      const Center(
                        child: AppLogo(),
                      ),

                    const SizedBox(height: 24),

                    header,

                    body,

                    const Spacer(),

                    footer,

                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}