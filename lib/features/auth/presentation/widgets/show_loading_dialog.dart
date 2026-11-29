import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';

void showLoadingDialog({required BuildContext context, required String title}) {
  showDialog(
    context: context,
    barrierDismissible: false,
    useRootNavigator: true,
    builder: (BuildContext context) {
      return PopScope(
        canPop: false,
        child: Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          elevation: 8,
          backgroundColor: AppColors.primary,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 7),
        
                const CircularProgressIndicator(
                  color: AppColors.accent,
                  strokeWidth: 5,
                ),
        
                const SizedBox(height: 15),
        
                Text(title, style: TextTheme.of(context).headlineMedium),
        
                const SizedBox(height: 10),
        
                Text(
                  'Please wait a moment...',
                  style: TextTheme.of(context).labelMedium,
                ),
        
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      );
    },
  );
}
