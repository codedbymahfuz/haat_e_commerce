import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/utils/color_helper.dart';

class ProductColorsListSection extends StatefulWidget {
  final List<String> colorNames;
  final ValueChanged<String>? onColorSelected;

  const ProductColorsListSection({
    super.key,
    this.colorNames = const ['red', 'yellow', 'blue', 'green'],
    this.onColorSelected,
  });

  @override
  State<ProductColorsListSection> createState() =>
      _ProductColorsListSectionState();
}

class _ProductColorsListSectionState extends State<ProductColorsListSection> {
  int _selectedIndex = 0;

  String _formatLabel(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return '';
    return trimmed[0].toUpperCase() + trimmed.substring(1).toLowerCase();
  }

  String currentSelectColor = '';

  @override
  Widget build(BuildContext context) {
   if (widget.colorNames.isEmpty) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Colour',
            style: TextTheme.of(context).titleMedium?.copyWith(fontSize: 16),
          ),
          const SizedBox(height: 6),
          Text(
            'Colors is empty', 
            style: TextTheme.of(context).bodyMedium?.copyWith(
              color: Colors.grey,
            ),
          ),
        ],
      );
    }

    final safeIndex = _selectedIndex < widget.colorNames.length
        ? _selectedIndex
        : 0;

    

    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Colour',
              style: TextTheme.of(context).titleMedium?.copyWith(fontSize: 15),
            ),

            const SizedBox(width: 10),

            Text(
              _formatLabel(currentSelectColor),
              style: TextTheme.of(context).labelMedium,
            ),
          ],
        ),

        const SizedBox(height: 8),

        Wrap(
          spacing: 8.0,
          runSpacing: 8.0,
          children: List.generate(widget.colorNames.length, (index) {
            final String rawName = widget.colorNames[index];
            final colorsName = rawName.toProductColor();
            final bool isSelected = safeIndex == index;

            return ChoiceChip(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              avatar: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: colorsName,
                  shape: BoxShape.circle,

                  border: Border.all(color: Colors.black12, width: 1),
                ),
              ),
              label: Text(
                _formatLabel(rawName),
                style: TextTheme.of(
                  context,
                ).labelMedium?.copyWith(color: AppColors.textPrimary),
              ),

              checkmarkColor: AppColors.primary,
              showCheckmark: false,
              selected: isSelected,
              selectedColor: AppColors.softGreen,
              backgroundColor: AppColors.primary,
              side: BorderSide(
                color: isSelected ? AppColors.accent : AppColors.border,
                width: isSelected ? 1.5 : 1.0,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              onSelected: (bool selected) {
                if (selected) {
                  currentSelectColor = rawName;
                  setState(() {
                    _selectedIndex = index;
                  });
                  widget.onColorSelected?.call(rawName);
                }
              },
            );
          }),
        ),
      ],
    );
  }
}
