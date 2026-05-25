import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_Colors.dart';
import 'app_fontd.dart';

abstract class AppTextStyles {
  static TextStyle font32BoldBlack() => TextStyle(
        fontSize: 32.sp,
        fontWeight: AppFontWeight.bold,
        color: Colors.black,
      );

  static TextStyle font24BoldBlack() => TextStyle(
        fontSize: 24.sp,
        fontWeight: AppFontWeight.bold,
        color: Colors.black,
        height: 1.2,
      );

  static TextStyle font20BoldBlack() => TextStyle(
        fontSize: 20.sp,
        fontWeight: AppFontWeight.bold,
        color: Colors.black,
      );

  static TextStyle font18BoldBlack() => TextStyle(
        fontSize: 18.sp,
        fontWeight: AppFontWeight.bold,
        color: Colors.black,
      );

  static TextStyle font16BoldBlack() => TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.bold,
        color: Colors.black,
      );

  static TextStyle font18BoldBlack87() => TextStyle(
        fontSize: 18.sp,
        fontWeight: AppFontWeight.bold,
        color: Colors.black87,
      );

  static TextStyle font16BoldBlack87() => TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.bold,
        color: Colors.black87,
      );

  static TextStyle font16SemiBoldGrey700() => TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.semiBold,
        color: Colors.grey[700],
      );

  static TextStyle font16MediumBlack87() => TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.medium,
        color: Colors.black87,
      );

  static TextStyle font14MediumGrey600() => TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.medium,
        color: Colors.grey[600],
      );

  // --- Regular / Grey Styles ---
  static TextStyle font14RegularGrey500() => TextStyle(
        fontSize: 14.sp,
        fontWeight: AppFontWeight.regular,
        color: Colors.grey[500],
      );

  static TextStyle font12RegularGrey600() => TextStyle(
        fontSize: 12.sp,
        fontWeight: AppFontWeight.regular,
        color: Colors.grey[600],
      );

  static TextStyle font16BoldBlue() => TextStyle(
        fontSize: 16.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.colorprimary,
      );

  static TextStyle font18BoldBlue() => TextStyle(
        fontSize: 18.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.colorprimary,
      );

  static TextStyle btnText({Color color = AppColors.buttonTextColor}) =>
      TextStyle(
        fontSize: 19.sp,
        fontWeight: AppFontWeight.semiBold,
        color: color,
      );

  static TextStyle welcomeHeading() => TextStyle(
        fontSize: 24.sp,
        fontWeight: AppFontWeight.bold,
        color: AppColors.colorfont_tiltle,
      );

  static TextStyle welcomeDescription() => TextStyle(
        fontSize: 14.sp,
        color: AppColors.colorfont_body1,
        height: 1.5.h,
      );
}
