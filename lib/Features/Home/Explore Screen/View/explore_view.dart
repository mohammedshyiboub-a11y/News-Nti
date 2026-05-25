import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../Core/app_paddings/app_padding.dart';
import '../../../../Core/Utils/app_text_styles.dart';
import 'wediget/article_list.dart';
import 'wediget/featured_card.dart';
import 'wediget/filter.dart';
import '../../../../Core/helper/navigator.dart';
import '../SearchScreen/View/search_view.dart';
import '../SearchScreen/manager/search_cubit.dart';
import '../data/explore_repo.dart';
import '../data/model_explore.dart';
import '../manager/explor_state.dart';
import '../manager/explore_cubit.dart';

class ExploreView extends StatefulWidget {
  const ExploreView({super.key});

  @override
  State<ExploreView> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreView> {
  @override
  void initState() {
    super.initState();
    context.read<ExploreCubit>().fetchArticles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: BlocBuilder<ExploreCubit, ExploreState>(
          builder: (context, state) {
            return CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                _buildAppBar(context),
                _buildCategoryBar(context, state),
                _buildBody(context, state),
              ],
            );
          },
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildAppBar(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 8.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Explore',
              style: TextStyle(
                fontSize: 32.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
                letterSpacing: -0.5,
              ),
            ),
            GestureDetector(
              onTap: () {
                MyNavigator.goTo(
                  context,
                  BlocProvider(
                    create: (_) => SearchCubit(ExploreRepoImpl()),
                    child: const SearchScreen(),
                  ),
                );
              },
              child: Container(
                width: 42.w,
                height: 42.w,
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F8F8),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Icon(Icons.search, size: 22.sp, color: Colors.black),
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildCategoryBar(BuildContext context, ExploreState state) {
    final selected = (state is ExploreSuccess)
        ? state.selectedCategory
        : context.read<ExploreCubit>().selectedCategory;

    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.only(bottom: 16.h, top: 8.h),
        child: CategoryFilterBar(
          selectedCategory: selected,
          onCategorySelected: (cat) => context.read<ExploreCubit>().changeCategory(cat),
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, ExploreState state) {
    if (state is ExploreLoading) {
      return const SliverFillRemaining(
        child: Center(child: CircularProgressIndicator(color: Color(0xFF2D5BD0))),
      );
    }
    if (state is ExploreSuccess) {
      return _buildArticlesList(state.articles);
    }
    return const SliverToBoxAdapter(child: SizedBox.shrink());
  }

  SliverToBoxAdapter _buildArticlesList(List<ArticleModel> articles) {
    if (articles.isEmpty) return const SliverToBoxAdapter(child: SizedBox.shrink());

    final featured = articles.first;
    final rest = articles.skip(1).toList();

    return SliverToBoxAdapter(
      child: Padding(
        padding: AppPaddings.horizontal20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FeaturedArticleCard(article: featured),
            SizedBox(height: 28.h),
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: rest.length,
              separatorBuilder: (_, __) => SizedBox(height: 24.h),
              itemBuilder: (context, index) => ArticleListItem(article: rest[index]),
            ),
            SizedBox(height: 24.h),
          ],
        ),
      ),
    );
  }
}
