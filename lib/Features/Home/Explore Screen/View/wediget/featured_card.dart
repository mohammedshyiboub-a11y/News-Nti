import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/Utils/app_text_styles.dart';
import '../../../../../Core/app_border/app_border.dart';
import '../../../../../Core/Utils/app_sizes.dart';
import '../../data/model_explore.dart';

class FeaturedArticleCard extends StatelessWidget {
  final ArticleModel article;
  const FeaturedArticleCard({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: AppBorders.radius16,
          child: Image.network(
            article.imageUrl ?? '',
            height: 220.h,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, loadingProgress) {
              if (loadingProgress == null) return child;
              return Container(
                height: 220.h,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: AppBorders.radius16,
                ),
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            },
            errorBuilder: (_, __, ___) => Container(
              height: 220.h,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: AppBorders.radius16,
              ),
              child: Icon(Icons.broken_image_outlined,
                  size: 50, color: Colors.grey.shade300),
            ),
          ),
        ),
        SizedBox(height: 16.h),

        Text(
          article.title,
          style: AppTextStyles.font24BoldBlack().copyWith(
            fontSize: 22.sp,
            height: 1.2,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        SizedBox(height: 12.h),

        Row(
          children: [
            CircleAvatar(
              radius: 14.r,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: article.authorImage.isNotEmpty
                  ? NetworkImage(article.authorImage)
                  : null,
              child: article.authorImage.isEmpty
                  ? Text(
                article.authorName.isNotEmpty
                    ? article.authorName[0].toUpperCase()
                    : '?',
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w600),
              )
                  : null,
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: Text(
                '${article.authorName} · ${article.date}',
                style: AppTextStyles.font12RegularGrey600(),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
