import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/utils/validation/validator.dart';
import 'package:haat_e_commerce/core/widgets/primary_button.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/forgot_password_screen.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/login_text_field.dart';

void showResetmailVerifySheet({
  required BuildContext context,
}) {
  showModalBottomSheet(
    showDragHandle: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    context: context,
    builder: (BuildContext sheetContext) {
      return _ResetMailVerifySheetContent(parentContext: context);
    },
  );
}

class _ResetMailVerifySheetContent extends StatefulWidget {
  final BuildContext parentContext;

  const _ResetMailVerifySheetContent({
    required this.parentContext,
  });

  @override
  State<_ResetMailVerifySheetContent> createState() =>
      _ResetMailVerifySheetContentState();
}

class _ResetMailVerifySheetContentState
    extends State<_ResetMailVerifySheetContent> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onContinue() {
    final isValid = _formKey.currentState?.validate() ?? false;
    if (!isValid) return;

    FocusScope.of(context).unfocus(); 
    Navigator.pop(context); 

    Navigator.push(
      widget.parentContext,
      MaterialPageRoute(
        builder: (_) => ForgotPasswordScreen(), 
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Reset password', style: textTheme.titleLarge),
            const SizedBox(height: 10),
            Text(
              'Enter your email to continue resetting your password.',
              style: textTheme.labelMedium?.copyWith(fontSize: 14),
              textAlign: TextAlign.center,
              maxLines: 3,
            ),
            const SizedBox(height: 15),
            AuthTextField(
              controller: _emailController,
              hintText: 'Email',
              validator: (value) =>
                  ValidatorTextField.emailValidCheck(email: value),
            ),
            const SizedBox(height: 10),
            PrimaryButton(
              title: 'Continue',
              onTap: _onContinue,
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}