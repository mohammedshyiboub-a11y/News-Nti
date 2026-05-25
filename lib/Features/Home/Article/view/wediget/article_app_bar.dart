import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../Core/helper/navigator.dart';
import '../../../../../../Core/Utils/app_colors.dart';
import '../../../../../../Core/Utils/app_sizes.dart';
import '../../../../../../Core/app_paddings/app_padding.dart';

class ArticleAppBar extends StatelessWidget {
  final bool isBookmarked;
  final VoidCallback onBookmarkTap;
  final VoidCallback onShareTap;

  const ArticleAppBar({
    super.key,
    required this.isBookmarked,
    required this.onBookmarkTap,
    required this.onShareTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.articleBarColor,
      padding: AppPaddings.searchFieldPadding,
      child: Row(
        children: [
          GestureDetector(
            onTap: () => MyNavigator.goBack(context),
            child: Icon(Icons.arrow_back, size: 24.sp, color: Colors.black),
          ),
          const Spacer(),
          GestureDetector(
            onTap: onBookmarkTap,
            child: Icon(
              isBookmarked ? Icons.bookmark : Icons.bookmark_border,
              size: 24.sp,
              color: Colors.black,
            ),
          ),
          AppSizes.w20,
          GestureDetector(
            onTap: onShareTap,
            child: Icon(Icons.reply, size: 24.sp, color: Colors.black),
          ),
        ],
      ),
    );
  }
}