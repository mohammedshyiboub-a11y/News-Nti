import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:share_plus/share_plus.dart';
import 'package:untitled3/Core/Utils/app_sizes.dart';
import 'package:untitled3/Core/Utils/app_text_styles.dart';
import 'package:untitled3/Core/app_paddings/app_padding.dart';
import 'package:untitled3/Features/Home/Article/view/wediget/article_app_bar.dart';
import 'package:untitled3/Features/Home/Article/view/wediget/article_author_row.dart';
import '../data/model/article_model.dart';
import '../manager/cubit/article_cubit.dart';
import '../manager/state/article_state.dart';

class ArticleDetailView extends StatelessWidget {
  final ArticleModel article;

  const ArticleDetailView({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ArticleCubit, ArticleState>(
      builder: (context, state) {
        final ArticleModel currentArticle = state is ArticleDetailState
            ? state.article
            : article;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: SystemUiOverlayStyle.light,
          child: Scaffold(
            backgroundColor: Colors.white,
            body: Column(
              children: [
                _buildHeroImage(currentArticle.imageUrl),
                ArticleAppBar(
                  isBookmarked: currentArticle.isBookmarked,
                  onBookmarkTap: () =>
                      ArticleCubit.get(context).toggleBookmarkOnDetail(currentArticle),
                  onShareTap: () => Share.share(currentArticle.url),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: AppPaddings.horizontal20Vertical16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentArticle.title,
                          style: AppTextStyles.font24BoldBlack().copyWith(fontSize: 26.sp),
                        ),
                        AppSizes.h16,
                        ArticleAuthorRow(
                          authorName: currentArticle.authorName,
                          authorImage: currentArticle.authorImage,
                          publishedAt: currentArticle.publishedAt,
                        ),
                        AppSizes.h24,
                        Text(
                          currentArticle.content,
                          style: AppTextStyles.font16MediumBlack87().copyWith(
                            fontSize: 17.sp,
                            height: 1.7,
                          ),
                        ),
                        AppSizes.h40,
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeroImage(String imageUrl) {
    return SizedBox(
      height: 280.h,
      width: double.infinity,
      child: imageUrl.isNotEmpty
          ? Image.network(
        imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => _placeholderImage(),
      )
          : _placeholderImage(),
    );
  }

  Widget _placeholderImage() {
    return Container(
      color: Colors.grey.shade300,
      child: const Icon(Icons.image_not_supported, color: Colors.grey, size: 60),
    );
  }
}
