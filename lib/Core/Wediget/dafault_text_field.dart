import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Utils/app_Colors.dart';
import '../Utils/app_text_styles.dart';
import '../app_border/app_border.dart';
import '../app_paddings/app_padding.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.prefixIcon,
    this.suffixIcon,
    this.hinttext,
    this.controller, required String hintText,
  });

  final TextEditingController? controller;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? hinttext;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        fillColor: AppColors.AppTextFieldColor,
        filled: true,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        hintText: hinttext,
        hintStyle: AppTextStyles.font16MediumBlack87(),
        contentPadding: AppPaddings.searchFieldPadding,
        enabledBorder: borderBuilder(color: AppColors.colorprimary.withOpacity(0.5)),
        focusedBorder: borderBuilder(color: AppColors.colorprimary, width: 2),
        border: borderBuilder(),
      ),
    );
  }

  OutlineInputBorder borderBuilder({Color color = AppColors.AppTextFieldColor, double width = 1}) =>
      OutlineInputBorder(
        borderRadius: AppBorders.radius12,
        borderSide: BorderSide(color: color, width: width),
      );
}