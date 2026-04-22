import 'package:flutter/material.dart';

class FilterChaips extends StatelessWidget {
  final String nameButton;
  final bool isSelected;
  final void Function() onTap;
  const FilterChaips({
    super.key,
    required this.nameButton,
    required this.onTap,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    ColorScheme color = Theme.of(context).colorScheme;

    return Row(
      children: [
        ElevatedButton(
          onPressed: onTap,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size(0, 30),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            backgroundColor:
                isSelected ? color.primary : color.onSurface.withOpacity(0.1),
            foregroundColor: isSelected
                ? color.surface.withOpacity(0.9)
                : color.onSurface.withOpacity(0.8),
            shadowColor: Colors.transparent,
          ),
          child: Text(nameButton),
        ),
        const SizedBox(width: 10)
      ],
    );
  }
}
