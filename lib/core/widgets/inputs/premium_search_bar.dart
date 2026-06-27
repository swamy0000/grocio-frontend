import 'package:flutter/material.dart';

class PremiumSearchBar extends StatelessWidget {
  const PremiumSearchBar({
    super.key,
    this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return TextField(
      readOnly: true,
      onTap: onTap,
      decoration: const InputDecoration(
        hintText: "Search groceries...",
        prefixIcon: Icon(Icons.search),
        suffixIcon: Icon(Icons.mic_none),
      ),
    );
  }
}