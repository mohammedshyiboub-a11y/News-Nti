import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../Core/Utils/app_colors.dart';
import '../../../../Core/Utils/app_sizes.dart';
import '../../../../Core/app_border/app_border.dart';
import '../../../../Core/app_paddings/app_padding.dart';
import '../../../../Core/Utils/app_text_styles.dart';
import '../../../../Core/Utils/app_assets_dart.dart';
import '../../../../Core/Wediget/main_card_item.dart';
import '../../../../Core/Wediget/popular_card_item.dart';
import '../manager/cubit/home_cubit.dart';
import '../manager/state/home_state.dart';

class HomeBody extends StatefulWidget {
  final String userName;
  const HomeBody({super.key, required this.userName});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  int _bannerIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: AppPaddings.horizontal20,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppSizes.h10,
            _buildHeader(widget.userName),
            AppSizes.h20,
            _buildBannerSection(),
            AppSizes.h10,
            _buildDotsSection(),
            AppSizes.h20,
            _buildSectionHeader('Most Popular'),
            AppSizes.h15,
            _buildPopularList(),
            AppSizes.h20,
          ],
        ),
      ),
    );
  }
  Widget _buildHeader(String userName) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Morning,',
              style: AppTextStyles.font14MediumGrey600(),
            ),
            Text(
              userName,
              style: AppTextStyles.font16MediumBlack87(),
            ),
            AppSizes.h4,
            Text(
              DateFormat('EEE d MMMM, y').format(DateTime.now()),
              style: AppTextStyles.font18BoldBlack(),
            ),
          ],
        ),
        _buildWeatherWidget(),
      ],
    );
  }

  Widget _buildWeatherWidget() {
    return BlocBuilder<HomeCubit, HomeStates>(
      buildWhen: (prev, curr) =>
          curr is HomeWeatherLoadingState ||
          curr is HomeWeatherSuccessState ||
          curr is HomeWeatherErrorState,
      builder: (context, state) {
        if (state is HomeWeatherSuccessState) {
          return Row(
            children: [
              Icon(
                state.condition.toLowerCase().contains('cloud')
                    ? Icons.cloud
                    : Icons.wb_sunny,
                color: Colors.orange,
                size: 28,
              ),
              AppSizes.w8,
              Text(
                '${state.condition} ${state.temp.toInt()}°C',
                style: AppTextStyles.font16SemiBoldGrey700(),
              ),
            ],
          );
        }
        if (state is HomeWeatherLoadingState) {
          return const SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          );
        }
        return Row(
          children: [
            const Icon(Icons.wb_sunny, color: Colors.orange, size: 28),
            AppSizes.w8,
            Text(
              '32°C',
              style: AppTextStyles.font16SemiBoldGrey700(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBannerSection() {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        if (state is HomeNewsLoadingState) {
          return SizedBox(height: 220.h, child: const Center(child: CircularProgressIndicator()));
        }

        final articles = (state is HomeNewsSuccessState) ? state.articles : [];
        if (articles.isEmpty) {
           return MainCardItem(
            imagePath: AppImages.weatherHail,
            title: "Experience the Serenity of Japan's Traditional Countryside",
            author: 'Luc Olinga',
          );
        }

        return SizedBox(
          height: 220.h,
          child: PageView.builder(
            onPageChanged: (index) => setState(() => _bannerIndex = index),
            itemCount: articles.length > 5 ? 5 : articles.length,
            itemBuilder: (context, index) {
              final art = articles[index];
              return MainCardItem(
                imagePath: art.imageUrl ?? AppImages.rectangle7,
                title: art.title,
                author: art.authorName,
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildDotsSection() {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final articles = (state is HomeNewsSuccessState) ? state.articles : [];
        final count = articles.isEmpty ? 3 : (articles.length > 5 ? 5 : articles.length);

        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            count,
            (index) => Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              width: _bannerIndex == index ? 20.w : 8.w,
              height: AppSizes.h8.height,
              decoration: BoxDecoration(
                color: _bannerIndex == index ? AppColors.brandBlue : Colors.grey[300],
                borderRadius: AppBorders.textFormRadius,
              ),
            ),
          ),
        );
      },
    );
  }


  Widget _buildSectionHeader(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.font20BoldBlack(),
        ),
        TextButton(
          onPressed: () {},
          child: Text('See More', style: AppTextStyles.font16BoldBlue()),
        ),
      ],
    );
  }

  Widget _buildPopularList() {
    return BlocBuilder<HomeCubit, HomeStates>(
      builder: (context, state) {
        final articles = (state is HomeNewsSuccessState) ? state.articles : [];
        if (articles.isEmpty) {
          return SizedBox(
            height: 280.h,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                PopularCardItem(
                  imagePath: AppImages.popular1,
                  title: 'The Pros and Cons of Remote Work',
                  category: 'Technology',
                ),
                AppSizes.w16,
                PopularCardItem(
                  imagePath: AppImages.popular2,
                  title: 'Nature Escapes: Waterfalls You Must Visit',
                  category: 'Travel',
                ),
              ],
            ),
          );
        }

        return SizedBox(
          height: 280.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: articles.length,
            separatorBuilder: (_, __) => AppSizes.w16,
            itemBuilder: (context, index) {
              final art = articles[index];
              return PopularCardItem(
                imagePath: art.imageUrl ?? AppImages.rectangle2,
                title: art.title,
                category: 'News',
              );
            },
          ),
        );
      },
    );
  }
}
