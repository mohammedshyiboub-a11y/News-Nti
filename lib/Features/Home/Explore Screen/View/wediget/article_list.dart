import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/app_border/app_border.dart';
import '../../../../../Core/Utils/app_text_styles.dart';
import '../../../../../Core/Utils/app_sizes.dart';
import '../../data/model_explore.dart';

class ArticleListItem extends StatelessWidget {
  final ArticleModel article;
  const ArticleListItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                article.title,
                style: TextStyle(
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w700,
                  color: Colors.black,
                  height: 1.2,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              SizedBox(height: 10.h),
              Row(
                children: [
                  CircleAvatar(
                    radius: 12.r,
                    backgroundColor: Colors.grey.shade200,
                    backgroundImage: article.authorImage.isNotEmpty
                        ? NetworkImage(article.authorImage)
                        : null,
                    child: article.authorImage.isEmpty
                        ? Text(
                            article.authorName.isNotEmpty
                                ? article.authorName[0].toUpperCase()
                                : '?',
                            style: TextStyle(
                              fontSize: 10.sp,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey.shade600,
                            ),
                          )
                        : null,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      '${article.authorName} · ${article.date}',
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: Colors.grey.shade500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: 16.w),
        ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Image.network(
            article.imageUrl ?? '',
            width: 85.w,
            height: 85.h,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 85.w,
              height: 85.h,
              color: Colors.grey.shade100,
              child: Icon(Icons.broken_image_outlined, color: Colors.grey.shade300),
            ),
          ),
        ),
      ],
    );
  }
}