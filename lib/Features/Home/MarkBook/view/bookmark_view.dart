import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../Core/app_border/app_border.dart';
import '../../../../Core/app_paddings/app_padding.dart';
import '../../../../Core/Utils/app_Colors.dart';
import '../../../../Core/Utils/app_sizes.dart';
import '../manager/cubit/bookmark_cubit.dart';
import '../manager/State/bookmark_state.dart';
import '../../Explore Screen/data/model_explore.dart';
import '../../../../Core/Wediget/dafault_Btn.dart';
import '../../../../Core/Utils/app_text_styles.dart';

class BookmarkView extends StatefulWidget {
  const BookmarkView({super.key});

  @override
  State<BookmarkView> createState() => _BookmarkViewState();
}

class _BookmarkViewState extends State<BookmarkView> {
  @override
  void initState() {
    super.initState();
    context.read<BookmarkCubit>().fetchBookmarks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: AppPaddings.vertical20,
              child: Text(
                'Bookmark',
                style: AppTextStyles.font32BoldBlack(),
              ),
            ),
            Expanded(
              child: BlocBuilder<BookmarkCubit, BookmarkState>(
                builder: (context, state) {
                  if (state is BookmarkLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is BookmarkSuccess) {
                    if (state.bookmarks.isEmpty) {
                      return Center(
                        child: Text(
                          'No bookmarks saved.',
                          style: AppTextStyles.font16MediumBlack87(),
                        ),
                      );
                    }
                    return ListView.separated(
                      padding: AppPaddings.horizontal20,
                      itemCount: state.bookmarks.length,
                      separatorBuilder: (context, index) => AppSizes.h24,
                      itemBuilder: (context, index) {
                        final article = state.bookmarks[index];
                        return _BookmarkItem(
                          article: article,
                          onDelete: () => _showDeleteDialog(context, article),
                        );
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, ArticleModel article) {
    showDialog(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.white,
        insetPadding: EdgeInsets.symmetric(horizontal: 40.w),
        shape: RoundedRectangleBorder(borderRadius: AppBorders.radius24),
        child: Padding(
          padding: AppPaddings.all24,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Sure You want to delete this item?',
                textAlign: TextAlign.center,
                style: AppTextStyles.font20BoldBlack(),
              ),
              AppSizes.h24,
              _BookmarkItem(article: article, showDelete: false, isSmall: true),
              AppSizes.h32,
              Row(
                children: [
                  Expanded(
                    child: CustomBtn(
                      width: double.infinity,
                      text: 'Yes, Delete',
                      onTap: () {
                        context.read<BookmarkCubit>().removeBookmark(article.title);
                        Navigator.pop(dialogContext);
                      },
                    ),
                  ),
                  AppSizes.w12,
                  Expanded(
                    child: CustomBtn(
                      width: double.infinity,
                      backgroundColor: Colors.grey[200],
                      textColor: Colors.black,
                      text: 'No',
                      onTap: () => Navigator.pop(dialogContext),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookmarkItem extends StatelessWidget {
  final ArticleModel article;
  final VoidCallback? onDelete;
  final bool showDelete;
  final bool isSmall;

  const _BookmarkItem({
    required this.article,
    this.onDelete,
    this.showDelete = true,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onLongPress: showDelete ? onDelete : null,
      borderRadius: AppBorders.radius12,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  article.title,
                  style: isSmall
                      ? AppTextStyles.font16BoldBlack87().copyWith(height: 1.3)
                      : AppTextStyles.font18BoldBlack87().copyWith(height: 1.3),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                AppSizes.h8,
                Text(
                  article.url ?? 'Interior',
                  style: AppTextStyles.font14RegularGrey500(),
                ),
              ],
            ),
          ),
          AppSizes.w16,
          ClipRRect(
            borderRadius: AppBorders.radius12,
            child: article.imageUrl != null && article.imageUrl!.startsWith('assets')
                ? Image.asset(
                    article.imageUrl!,
                    width: isSmall ? 80.w : 100.w,
                    height: isSmall ? 60.h : 70.h,
                    fit: BoxFit.cover,
                  )
                : Image.network(
                    article.imageUrl ?? '',
                    width: isSmall ? 80.w : 100.w,
                    height: isSmall ? 60.h : 70.h,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: isSmall ? 80.w : 100.w,
                      height: isSmall ? 60.h : 70.h,
                      color: Colors.grey[300],
                      child: const Icon(Icons.image, color: Colors.white),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}
