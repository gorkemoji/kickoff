import 'package:kickoff/core/extension/l10n_extension.dart';
import 'package:kickoff/core/extension/email_extension.dart';
import 'package:kickoff/core/widget/base_textfield.dart';
import 'package:material_ui/material_ui.dart';

class BaseEmailTextField extends StatelessWidget {
  final TextEditingController controller;
  final String? labelText;
  final String? hintText;

  const BaseEmailTextField({super.key, required this.controller,
    this.labelText = 'E-mail',
    this.hintText = 'name@neonapps.co',
  });

  @override
  Widget build(BuildContext context) {
    return BaseTextField(
      controller: controller,
      labelText: labelText,
      hintText: hintText,
      prefixIcon: Icons.email_outlined,
      keyboardType: TextInputType.emailAddress,
      validator: (value) {
        if (value == null || value.trim().isEmpty) return context.locale.enterEmail;
        if (!value.trim().isValidEmail()) return context.locale.invalidEmail;
        return null;
      },
    );
  }
}