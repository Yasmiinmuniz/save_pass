import 'package:flutter/material.dart';
import 'package:save_pass/ui/colors.dart';
import 'package:save_pass/ui/text_styles.dart';

/// Campo de formulário com validação, no mesmo estilo dos campos do app.
///
/// Diferente do [CustomTextField], não tem altura fixa, para que a mensagem
/// de erro apareça abaixo do campo sem cortar o conteúdo.
class AppFormField extends StatelessWidget {
  const AppFormField({
    super.key,
    required this.label,
    required this.hintText,
    required this.controller,
    required this.icon,
    this.validator,
    this.obscureText = false,
    this.suffix,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
  });

  final String label;
  final String hintText;
  final TextEditingController controller;
  final IconData icon;
  final String? Function(String?)? validator;
  final bool obscureText;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;

  static const _radius = BorderRadius.all(Radius.circular(8));

  OutlineInputBorder _border(Color color, [double width = 1]) {
    return OutlineInputBorder(
      borderRadius: _radius,
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyle.bodyText1),
        const SizedBox(height: 12),
        TextFormField(
          controller: controller,
          validator: validator,
          obscureText: obscureText,
          keyboardType: keyboardType,
          textInputAction: textInputAction,
          autofillHints: autofillHints,
          cursorColor: AppColors.accent,
          style: AppTextStyle.bodyText1,
          decoration: InputDecoration(
            filled: true,
            fillColor: AppColors.black800,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            prefixIcon: Icon(icon, color: AppColors.gray500),
            suffixIcon: suffix,
            hintText: hintText,
            hintStyle:
                AppTextStyle.bodyText1.copyWith(color: AppColors.gray500),
            errorStyle: AppTextStyle.caption.copyWith(color: AppColors.red),
            errorMaxLines: 2,
            border: _border(Colors.transparent),
            enabledBorder: _border(Colors.transparent),
            focusedBorder: _border(AppColors.accent, 2),
            errorBorder: _border(AppColors.red),
            focusedErrorBorder: _border(AppColors.red, 2),
          ),
        ),
      ],
    );
  }
}
