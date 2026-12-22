import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/widgets/quantity_selector.dart';
import 'package:haat_e_commerce/core/widgets/primary_button.dart';

class CartActionSection extends StatefulWidget {
  final bool isGuest;
  const CartActionSection({super.key, this.isGuest = false});

  @override
  State<CartActionSection> createState() => _CartActionSectionState();
}

class _CartActionSectionState extends State<CartActionSection> {
  int count = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 63,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: widget.isGuest
            ? _buildGuestCart()
            : Row(
                children: [
                  QuantitySelector(
                    onTapRemove: () {
                      if (count > 1) {
                        setState(() {
                          count--;
                        });
                      }
                    },
                    countItem: count.toString(),
                    onTapIncrease: () {
                      setState(() {
                        count++;
                      });
                    },
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: PrimaryButton(title: 'Add - ৳${count * 3290}'),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _buildGuestCart() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.primary,
        border: Border.all(color: AppColors.accent),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.notifications, color: AppColors.accent),
          const SizedBox(width: 6),

          Text(
            'Notify me when available',
            style: TextTheme.of(
              context,
            ).titleMedium?.copyWith(color: AppColors.accent),
          ),
        ],
      ),
    );
  }
}

