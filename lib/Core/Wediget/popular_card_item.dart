import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../app_border/app_border.dart';
import '../Utils/app_text_styles.dart';
import '../Utils/app_sizes.dart';

class PopularCardItem extends StatelessWidget {
  final String imagePath;
  final String title;
  final String category;

  const PopularCardItem({
    super.key,
    required this.imagePath,
    required this.title,
    required this.category,
  });

  @override
  Widget build(BuildContext context) {
    Widget imageWidget;
    if (imagePath.startsWith('assets/')) {
      imageWidget = Image.asset(
        imagePath,
        height: 160.h,
        width: 240.w,
        fit: BoxFit.cover,
      );
    } else {
      imageWidget = Image.network(
        imagePath,
        height: 160.h,
        width: 240.w,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          height: 160.h,
          width: 240.w,
          color: Colors.grey[300],
          child: const Icon(Icons.broken_image),
        ),
      );
    }

    return SizedBox(
      width: 240.w,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: AppBorders.textFormField,
            child: imageWidget,
          ),
          AppSizes.h10,
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.font16BoldBlack(),
          ),
          AppSizes.h5,
          Text(
            category,
            style: AppTextStyles.font14RegularGrey500(),
          ),
        ],
      ),
    );
  }
}
