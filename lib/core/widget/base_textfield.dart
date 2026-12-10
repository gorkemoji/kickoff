import 'package:kickoff/app/common/constant/app_colors.dart';
import 'package:kickoff/app/common/constant/app_typography.dart';
import 'package:material_ui/material_ui.dart';

class BaseTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final FocusNode? focusNode;
  final bool enabled;
  final Color? fillColor;
  final int maxLines;

  const BaseTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.focusNode,
    this.enabled = true,
    this.fillColor,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(controller: controller, obscureText: obscureText, keyboardType: keyboardType,
      textInputAction: textInputAction,
      validator: validator,
      onChanged: onChanged,
      onFieldSubmitted: onFieldSubmitted,
      focusNode: focusNode,
      enabled: enabled,
      maxLines: maxLines,
      style: AppTypography.s14W400,
      decoration: InputDecoration(hintText: hintText, hintStyle: AppTypography.s14W400.copyWith(color: Colors.grey),
        labelText: labelText,
        labelStyle: AppTypography.s14W400.copyWith(color: Colors.grey),
        filled: true,
        fillColor: fillColor ?? AppColors.darkGrey,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: Colors.grey) : null,
        suffixIcon: suffixIcon,
        contentPadding: const .symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(borderRadius: .circular(8), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: .circular(8), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: .circular(8), borderSide: BorderSide(color: AppColors.accent, width: 1.5)),
        errorBorder: OutlineInputBorder(borderRadius: .circular(8), borderSide: const BorderSide(color: Colors.red, width: 1.5)),
        focusedErrorBorder: OutlineInputBorder(borderRadius: .circular(8), borderSide: const BorderSide(color: Colors.red, width: 1.5)),
      ),
    );
  }
}