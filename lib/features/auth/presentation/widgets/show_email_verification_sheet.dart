import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';

void showEmailVerificationSheet({
  required BuildContext context,
  required VoidCallback onTap,
}) {
  showModalBottomSheet(
    showDragHandle: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    context: context,
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(7),

              decoration: BoxDecoration(
                color: AppColors.softGreen,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.email_outlined,
                color: AppColors.accent,
                size: 30,
              ),
            ),

            const SizedBox(height: 16),

            Text('Check your inbox', style: TextTheme.of(context).titleLarge),

            const SizedBox(height: 10),

            Text(
              'We sent you a verification link. Open Gmail to confirm your email address.',
              style: TextTheme.of(context).labelMedium?.copyWith(fontSize: 14),
              textAlign: TextAlign.center,
              maxLines: 3,
            ),

            Padding(
              padding: const EdgeInsets.only(
                right: 15,
                left: 15,
                top: 16,
                bottom: 10,
              ),
              child: GestureDetector(
                onTap: onTap,
                child: Container(
                  height: 50,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Icon(Icons.email, color: Colors.white),

                      const SizedBox(width: 8),

                      Text(
                        'Open Gmail',
                        style: TextTheme.of(
                          context,
                        ).labelMedium?.copyWith(color: AppColors.primary),
                      ),

                      const SizedBox(height: 9),
                    ],
                  ),
                ),
              ),
            ),

            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Not now', style: TextTheme.of(context).labelMedium),
            ),
          ],
        ),
      );
    },
  );
}
