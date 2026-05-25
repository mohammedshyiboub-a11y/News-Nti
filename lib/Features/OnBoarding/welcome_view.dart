import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../Core/Cache/cache_helper.dart';
import '../../Core/Cache/cache_keys.dart';
import '../../Core/Utils/app_assets_dart.dart';
import '../../Core/Utils/app_text_styles.dart';
import '../../Core/Utils/app_sizes.dart';
import '../../Core/Utils/app_colors.dart';
import '../../Core/app_border/app_border.dart';
import '../../Core/Wediget/dafault_Btn.dart';
import '../../Core/helper/navigator.dart';
import '../Auth/views/get_start.dart';

class WelcomeView extends StatelessWidget {
  const WelcomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.brandBlue, 
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: MediaQuery.of(context).size.height * 0.6,
            child: Image.asset(
              AppImages.welcome,
              fit: BoxFit.cover,
            ),
          ),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 32.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(32.r),
                  topRight: Radius.circular(32.r),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Get The Latest News\nAnd Updates',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.welcomeHeading().copyWith(
                      fontSize: 28.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  AppSizes.h16,
                  Text(
                    'From Politics to Entertainment: Your One-Stop Source '
                    'for Comprehensive Coverage of the Latest News and '
                    'Developments Across the Globe will be right on your hand.',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.welcomeDescription().copyWith(
                      fontSize: 14.sp,
                      color: Colors.grey[600],
                    ),
                  ),
                  AppSizes.h32,
                  CustomBtn(
                    width: 180.w,
                    text: 'Explore →',
                    onTap: () async {
                      await CacheHelper.setValue(key: CacheKeys.firstOpen, value: false);
                      if (context.mounted) {
                        MyNavigator.goTo(
                          context,
                          const GetStartView(),
                          type: NavigatorType.pushReplacement,
                        );
                      }
                    },
                  ),
                  AppSizes.h16,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
