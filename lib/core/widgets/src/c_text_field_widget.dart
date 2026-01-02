import 'package:flutter/material.dart';
import 'package:wi_cash/core/core.dart';

class CTextFieldWidget extends StatelessWidget with AppContextMixin {
  final TextEditingController controller;
  final Widget? prefixIcon;
  final String hintText;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;

  const CTextFieldWidget({
    super.key,
    required this.controller,
    this.prefixIcon,
    required this.hintText,
    this.keyboardType,
    this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      onTapOutside: (val) {
        FocusScope.of(context).unfocus();
      },
      onChanged: onChanged,
      validator: validator,
      style: regularStyle.copyWith(color: AppColors.primary, fontSize: c.sizes.fontSize14),
      decoration: InputDecoration(
        constraints: BoxConstraints.tight(Size.fromHeight(50)),
        prefixIcon: prefixIcon,
        contentPadding: c.paddings.h16V12,
        hintText: hintText,
        hintStyle: regularStyle.copyWith(color: AppColors.subtitle, fontSize: c.sizes.fontSize14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),
          borderSide: BorderSide(color: AppColors.lavenderBlue),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(40),
          borderSide: BorderSide(color: AppColors.primary),
        ),
        visualDensity: VisualDensity.comfortable,
      ),
    );
  }
}

class TextFieldWithTitle extends StatelessWidget with AppContextMixin {
  final String title;
  final TextEditingController controller;
  final Widget? prefixIcon;
  final String hintText;
  final TextInputType? keyboardType;
  final void Function(String)? onChanged;
  final String? Function(String?)? validator;

  const TextFieldWithTitle({
    super.key,
    required this.title,
    required this.controller,
    this.prefixIcon,
    required this.hintText,
    this.keyboardType,
    this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: c.sizes.spacing8,
      children: [
        CFieldTitleText(title: title),
        CTextFieldWidget(
          controller: controller,
          keyboardType: keyboardType,
          hintText: hintText,
          prefixIcon: prefixIcon,
          onChanged: onChanged,
          validator: validator,
        ),
      ],
    );
  }
}
