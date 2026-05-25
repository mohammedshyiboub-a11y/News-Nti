import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../Utils/app_assets_dart.dart';
import '../Utils/app_colors.dart';
import '../app_border/app_border.dart';
import '../app_paddings/app_padding.dart';
import 'custom_svg_wrapper.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: AppPaddings.all20,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(AppIcon.home, 'Home', 0),
          _navItem(AppIcon.earth, 'Explore', 1),
          _navItem(AppIcon.book, 'Bookmark', 2),
          _navItem(AppIcon.vector, 'Weather', 3),
        ],
      ),
    );
  }

  Widget _navItem(String iconPath, String label, int index) {
    final bool isSelected = currentIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: isSelected
            ? BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(30.r),
        )
            : const BoxDecoration(),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomSvgWrapper(
              path: iconPath,
              color: isSelected ? Colors.white : Colors.grey,
            ),
            if (isSelected)
              Padding(
                padding: EdgeInsets.only(left: 8.w),
                child: Text(
                  label,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 12.sp,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}