import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/Utils/app_sizes.dart';
import '../../../../../Core/Utils/app_text_styles.dart';

class ArticleAuthorRow extends StatelessWidget {
  final String authorName;
  final String authorImage;
  final String publishedAt;

  const ArticleAuthorRow({
    super.key,
    required this.authorName,
    required this.authorImage,
    required this.publishedAt,
  });

  String _formatDate(String rawDate) {
    try {
      final dt = DateTime.parse(rawDate);
      const months = [
        'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
        'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
      ];
      return '${months[dt.month - 1]} ${dt.day}, ${dt.year}';
    } catch (_) {
      return rawDate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 18.r,
          backgroundColor: Colors.grey.shade300,
          backgroundImage: authorImage.isNotEmpty ? NetworkImage(authorImage) : null,
          child: authorImage.isEmpty
              ? Icon(Icons.person, size: 20.sp, color: Colors.grey)
              : null,
        ),
        AppSizes.w10,
        Text(
          '$authorName · ${_formatDate(publishedAt)}',
          style: AppTextStyles.font12RegularGrey600().copyWith(fontSize: 13.sp),
        ),
      ],
    );
  }
}