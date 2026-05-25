import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:untitled3/Features/Home/Weather%20Screen/view/weather_view.dart';
import '../../../../Core/Utils/app_text_styles.dart';
import '../../../../Core/Utils/app_colors.dart';
import '../../../../Core/Wediget/custom_nav_bar.dart';
import '../../Explore Screen/View/explore_view.dart';
import '../../Explore Screen/data/explore_repo.dart';
import '../../Explore Screen/manager/explore_cubit.dart';
import '../../MarkBook/data/bookmark_repo.dart';
import '../../MarkBook/manager/cubit/bookmark_cubit.dart';
import '../../MarkBook/view/bookmark_view.dart';
import '../manager/cubit/home_cubit.dart';
import 'home_body.dart';

class HomeView extends StatelessWidget {
  final String userName;
  final String city;

  const HomeView({super.key, required this.userName, required this.city});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => HomeCubit()
            ..getWeather(city: city)
            ..fetchTopHeadlines(),
        ),
        BlocProvider(
          create: (context) => ExploreCubit(ExploreRepoImpl()),
        ),
        BlocProvider(
          create: (context) => BookmarkCubit(BookmarkRepoImpl()),
        ),
      ],
      child: HomeViewContent(userName: userName, city: city),
    );
  }
}

class HomeViewContent extends StatefulWidget {
  final String userName;
  final String city;
  const HomeViewContent({super.key, required this.userName, required this.city});

  @override
  State<HomeViewContent> createState() => _HomeViewContentState();
}

class _HomeViewContentState extends State<HomeViewContent> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final List<Widget> screens = [
      HomeBody(userName: widget.userName),
      const ExploreView(),
      const BookmarkView(),
      const WeatherView(),
    ];

    return Scaffold(
      backgroundColor: AppColors.greyBackground,
      body: IndexedStack(
        index: _currentIndex,
        children: screens,
      ),
      bottomNavigationBar: CustomNavBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          if (index == 0) {
            context.read<HomeCubit>().getWeather(city: widget.city);
            context.read<HomeCubit>().fetchTopHeadlines();
          } else if (index == 1) {
            context.read<ExploreCubit>().fetchArticles();
          }
        },
      ),
    );
  }
}
