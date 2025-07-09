import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:flutter/material.dart';

typedef OnValidator = String? Function(String?)?;

class CustomTextFormField extends StatelessWidget {
  Color colorBorderSide;

  Color? cursorColor;

  String? hintText;

  TextStyle? hintStyle;

  String? labelText;

  TextStyle? labelStyle;

  Widget? prefixIcon;

  Widget? suffixIcon;

  TextEditingController controller;

  OnValidator? validator;

  TextInputType? keyboardType;

  bool obscureText;

  String? obscuringCharacter;
  int? maxLines;

  CustomTextFormField({
    super.key,
    this.colorBorderSide = AppColors.greyColor,
    this.cursorColor,
    this.hintText,
    this.hintStyle,
    this.labelText,
    this.labelStyle,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines,
    required this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.obscuringCharacter,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines ?? 1,
      decoration: InputDecoration(
          enabledBorder:
              builtDecorationBorder(colorBorderSide: colorBorderSide),
          focusedBorder:
              builtDecorationBorder(colorBorderSide: colorBorderSide),
          errorBorder:
              builtDecorationBorder(colorBorderSide: AppColors.redColor),
          focusedErrorBorder:
              builtDecorationBorder(colorBorderSide: AppColors.redColor),
          hintText: hintText,
          hintStyle: hintStyle ?? AppStyles.medium16Grey,
          labelText: labelText,
          labelStyle: labelStyle ?? AppStyles.medium16Grey,
          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          errorStyle:
              AppStyles.medium16Grey.copyWith(color: AppColors.redColor)),
      cursorColor: cursorColor,
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      obscuringCharacter: obscuringCharacter ?? '.',
    );
  }

  OutlineInputBorder builtDecorationBorder({required Color colorBorderSide}) {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: colorBorderSide, width: 1));
  }
}
