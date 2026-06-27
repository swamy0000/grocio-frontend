import 'package:flutter/material.dart';

import '../models/address_type.dart';

class AddressTitleSelector extends StatelessWidget {
  const AddressTitleSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final AddressType selected;

  final ValueChanged<AddressType> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Address Type",
          style: Theme.of(context).textTheme.titleMedium,
        ),

        const SizedBox(height: 12),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: AddressType.values.map((type) {
            final isSelected = type == selected;

            return ChoiceChip(
              label: Text(type.label),

              selected: isSelected,

              showCheckmark: false,

              avatar: Icon(
                type.icon,
                size: 18,
              ),

              onSelected: (_) {
                onChanged(type);
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}