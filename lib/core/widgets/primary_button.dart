import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';

class PrimaryButton extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  final String title;
  final void Function()? onTap;
  final Color? buttonColor;
  final bool isLoading;
  final TextStyle? textStyle;
  final BoxBorder? border;

  const PrimaryButton({
    super.key,
    required this.title,
    this.onTap,
    this.padding,
    this.buttonColor,
    this.isLoading = false,
    this.textStyle, this.border,
  });

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Container(
        padding: padding ?? EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: buttonColor ?? AppColors.accent,
          borderRadius: BorderRadius.circular(12),
          border: border ?? Border.all(color: AppColors.border, ),
        ),

        child: Center(
          child: isLoading ? SizedBox(
            height: 25,
            width: 25,
          )
           : Text(
            title,
            style:
                textStyle ??
                theme.titleMedium?.copyWith(color: AppColors.primary),
          ),
        ),
      ),
    );
  }
}
