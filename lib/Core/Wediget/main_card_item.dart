import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../app_border/app_border.dart';
import '../app_paddings/app_padding.dart';
import '../Utils/app_text_styles.dart';
import '../Utils/app_sizes.dart';

class MainCardItem extends StatelessWidget {
  final String imagePath;
  final String title;
  final String author;

  const MainCardItem({
    super.key,
    required this.imagePath,
    required this.title,
    required this.author,
  });

  @override
  Widget build(BuildContext context) {
    ImageProvider imageProvider;
    if (imagePath.startsWith('assets/')) {
      imageProvider = AssetImage(imagePath);
    } else {
      imageProvider = NetworkImage(imagePath);
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: AppBorders.radius20,
        image: DecorationImage(
          image: imageProvider,
          fit: BoxFit.cover,
          onError: (exception, stackTrace) {
            // Log or handle error
          },
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: AppBorders.radius20,
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [Colors.black.withOpacity(0.8), Colors.transparent],
          ),
        ),
        padding: AppPaddings.mainCardPadding,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.font18BoldBlack().copyWith(color: Colors.white),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            AppSizes.h8,
            Text(
              author,
              style: AppTextStyles.font14RegularGrey500().copyWith(color: Colors.white70),
            ),
          ],
        ),
      ),
    );
  }
}
