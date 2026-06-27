import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../../../shared/widgets/buttons/app_primary_button.dart';

import '../providers/profile_provider.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;

  late final TextEditingController _phoneController;

  late final TextEditingController _emailController;

  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_initialized) return;

    final provider = context.read<ProfileProvider>();

    final profile = provider.profile!;

    _nameController = TextEditingController(text: profile.name);

    _phoneController = TextEditingController(text: profile.phoneNumber);

    _emailController = TextEditingController(text: profile.email);

    _initialized = true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();

    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final provider = context.read<ProfileProvider>();

    final success = await provider.updateProfile(
      name: _nameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Profile updated successfully.")),
      );
      context.pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(provider.errorMessage ?? "Unable to update profile."),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileProvider>(
      builder: (_, provider, __) {
        return Scaffold(
          appBar: AppBar(title: const Text("Edit Profile")),

          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),

              child: Form(
                key: _formKey,

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text("Personal Information", style: AppTextStyles.title2),

                    const SizedBox(height: AppSpacing.xl),

                    //----------------------------------
                    // Name
                    //----------------------------------
                    TextFormField(
                      controller: _nameController,

                      textInputAction: TextInputAction.next,

                      decoration: const InputDecoration(
                        labelText: "Full Name",
                        prefixIcon: Icon(Icons.person),
                      ),

                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Enter your name";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    //----------------------------------
                    // Phone
                    //----------------------------------
                    TextFormField(
                      controller: _phoneController,

                      keyboardType: TextInputType.phone,

                      textInputAction: TextInputAction.next,

                      decoration: const InputDecoration(
                        labelText: "Phone Number",
                        prefixIcon: Icon(Icons.phone),
                      ),

                      validator: (value) {
                        if (value == null || value.trim().length != 10) {
                          return "Enter valid phone number";
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: AppSpacing.lg),

                    //----------------------------------
                    // Email
                    //----------------------------------
                    TextFormField(
                      controller: _emailController,

                      enabled: false,

                      decoration: const InputDecoration(
                        labelText: "Email",
                        prefixIcon: Icon(Icons.email),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xxxl),

                    //----------------------------------
                    // Save Button
                    //----------------------------------
                    SizedBox(
                      width: double.infinity,

                      child: AppPrimaryButton(
                        text: "Save Changes",

                        loading: provider.isUpdating,

                        onPressed: _save,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
