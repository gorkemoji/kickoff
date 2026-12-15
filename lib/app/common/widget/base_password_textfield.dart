import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/widget/base_textfield.dart';
import 'package:material_ui/material_ui.dart';

class BasePasswordTextField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final String hintText;
  final bool isObscure;
  final VoidCallback onToggleVisibility;
  final String? Function(String?)? validator;

  const BasePasswordTextField({super.key,
    required this.controller,
    this.labelText = 'Password',
    this.hintText = '****',
    required this.isObscure,
    required this.onToggleVisibility,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return BaseTextField(controller: controller,
      labelText: labelText,
      hintText: hintText,
      prefixIcon: Icons.lock_outline,
      obscureText: isObscure,
      suffixIcon: IconButton(onPressed: onToggleVisibility,
        icon: Icon(isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined, color: Colors.grey),
      ),
      validator: validator ?? (value) {
        if (value == null || value.trim().isEmpty) return context.locale.invalidPassword;
        if (value.trim().length < 6) return context.locale.weakPassword;
        return null;
      },
    );
  }
}