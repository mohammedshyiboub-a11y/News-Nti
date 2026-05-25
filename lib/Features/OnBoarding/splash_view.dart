import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled3/Features/OnBoarding/welcome_view.dart';
import '../../Core/Cache/cache_helper.dart';
import '../../Core/Cache/cache_keys.dart';
import '../../Core/Utils/app_assets_dart.dart';
import '../../Core/Wediget/custom_svg_wrapper.dart';
import '../../Core/helper/navigator.dart';
import '../Auth/views/get_start.dart';
import '../Home/Home Screen/views/Home_view.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    _navigateToNext();
  }

  void _navigateToNext() {
    Future.delayed(const Duration(seconds: 3)).then((v) {
      if (!mounted) return;

      final bool isFirstOpen = CacheHelper.getValue(key: CacheKeys.firstOpen) as bool? ?? true;
      final String? userName = CacheHelper.getValue(key: 'userName') as String?;
      final String city = CacheHelper.getValue(key: CacheKeys.lastCity) as String? ?? "Cairo";

      Widget destination;

      if (isFirstOpen) {
        destination = const WelcomeView();
      } else if (userName == null) {
        destination = const GetStartView();
      } else {
        destination = HomeView(userName: userName!, city: city);
      }

      MyNavigator.goTo(context, destination, type: NavigatorType.pushReplacement);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: CustomSvgWrapper(
          path: AppImages.logo,
          height: 100.h,
          width: 200.w,
        ),
      ),
    );
  }
}
