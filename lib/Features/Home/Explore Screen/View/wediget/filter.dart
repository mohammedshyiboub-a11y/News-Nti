import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../Core/Utils/app_Colors.dart';
import '../../../../../Core/Utils/app_sizes.dart';
import '../../../../../Core/Utils/app_text_styles.dart';
import '../../../../../Core/app_border/app_border.dart';
import '../../../../../Core/app_paddings/app_padding.dart';
import '../../manager/explore_cubit.dart';

class CategoryFilterBar extends StatelessWidget {
  final String selectedCategory;
  final ValueChanged<String> onCategorySelected;
  final List<String>? customCategories;
  final Map<String, int>? counts;

  const CategoryFilterBar({
    super.key,
    required this.selectedCategory,
    required this.onCategorySelected,
    this.customCategories,
    this.counts,
  });

  @override
  Widget build(BuildContext context) {
    final list = customCategories ?? ExploreCubit.categories;
    
    return SizedBox(
      height: AppSizes.h40.height,
      child: ListView.separated(
        padding: AppPaddings.horizontal20,
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        separatorBuilder: (_, __) => AppSizes.w12,
        itemBuilder: (context, index) {
          final category = list[index];
          final isSelected = category == selectedCategory;
          final count = counts?[category];

          return GestureDetector(
            onTap: () => onCategorySelected(category),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFE8EFFF) : Colors.transparent,
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF2D5BD0)
                      : Colors.grey.shade300,
                  width: isSelected ? 1.5 : 1,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    category,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      color: isSelected ? const Color(0xFF2D5BD0) : Colors.black87,
                    ),
                  ),
                  if (count != null) ...[
                    SizedBox(width: 4.w),
                    Text(
                      '($count)',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: isSelected 
                            ? const Color(0xFF2D5BD0).withOpacity(0.6) 
                            : Colors.grey.shade500,
                      ),
                    ),
                  ]
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
