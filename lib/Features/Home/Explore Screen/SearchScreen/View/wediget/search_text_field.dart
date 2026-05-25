import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../Core/app_border/app_border.dart';
import '../../../../../../Core/app_paddings/app_padding.dart';
import '../../../../../../Core/Utils/app_text_styles.dart';
import '../../../../../../Core/Utils/app_colors.dart';

class SearchTextField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const SearchTextField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: true,
      onChanged: onChanged,
      textInputAction: TextInputAction.search,
      style: AppTextStyles.font14RegularGrey500().copyWith(
        fontSize: 15.sp,
        color: Colors.black87,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: const Color(0xFFF8F8F8),
        hintText: 'Search articles...',
        hintStyle: AppTextStyles.font14RegularGrey500().copyWith(
          fontSize: 15.sp,
          color: const Color(0xFFBDBDBD),
        ),
        prefixIcon: Icon(Icons.search_rounded, color: const Color(0xFFBDBDBD), size: 22.sp),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (_, value, __) {
            if (value.text.isEmpty) return const SizedBox.shrink();
            return GestureDetector(
              onTap: onClear,
              child: Padding(
                padding: EdgeInsets.all(10.r),
                child: Container(
                  width: 18.w,
                  height: 18.w,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.close, color: Colors.white, size: 11.sp),
                ),
              ),
            );
          },
        ),

        contentPadding: AppPaddings.searchFieldPadding,

        enabledBorder: OutlineInputBorder(
          borderRadius: AppBorders.radius12,
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: AppBorders.radius12,
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        border: OutlineInputBorder(
          borderRadius: AppBorders.radius12,
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
      ),
    );
  }
}
