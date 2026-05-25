import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../Core/Utils/app_text_styles.dart';

class SearchEmptyState extends StatelessWidget {
  final String? query;

  const SearchEmptyState({super.key, this.query});

  @override
  Widget build(BuildContext context) {
    final bool isNoResults = query != null && query!.isNotEmpty;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80.w,
              height: 80.w,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isNoResults ? Icons.search_off_rounded : Icons.search_rounded,
                size: 36.sp,
                color: Colors.grey.shade400,
              ),
            ),
            SizedBox(height: 20.h),
            Text(
              isNoResults ? 'No results found' : 'Search articles',
              style: AppTextStyles.font18BoldBlack(),
            ),
            SizedBox(height: 8.h),
            Text(
              isNoResults
                  ? 'No articles match "$query".\nTry different keywords.'
                  : 'Search for articles, topics,\nor authors',
              textAlign: TextAlign.center,
              style: AppTextStyles.font14RegularGrey500(),
            ),
          ],
        ),
      ),
    );
  }
}
