import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';

class LabeledDivider extends StatelessWidget {
  const LabeledDivider({
    super.key,
    this.text = 'or sign up with',
  });

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Row(
      children: [
        Expanded(
          child: Divider(
            color: AppColors.grey,
            indent: 12,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          text,
          style: theme.labelMedium,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Divider(
            color: AppColors.grey,
            endIndent: 12,
          ),
        ),
      ],
    );
  }
}