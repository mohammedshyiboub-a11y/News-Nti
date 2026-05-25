import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Utils/app_text_styles.dart';
import '../Utils/app_Colors.dart';
import '../app_border/app_border.dart';
import '../app_paddings/app_padding.dart';

class CustomBtn extends StatelessWidget {
  const CustomBtn({
    super.key,
    this.text,
    this.onPressed,
    this.onTap,
    required this.width,
    this.backgroundColor,
    this.textColor,
  });

  final String? text;
  final double width;
  final VoidCallback? onPressed;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.colorprimary,
          shape: RoundedRectangleBorder(
            borderRadius: AppBorders.radius30,
          ),
          elevation: backgroundColor == null ? 10 : 0,
          shadowColor: backgroundColor == null ? AppColors.colorprimary : Colors.transparent,
          padding: EdgeInsets.symmetric(vertical: 12.h),
        ),
        onPressed: onTap ?? onPressed,
        child: Text(
          text ?? '',
          style: AppTextStyles.btnText(color: textColor ?? AppColors.buttonTextColor),
        ),
      ),
    );
  }
}
