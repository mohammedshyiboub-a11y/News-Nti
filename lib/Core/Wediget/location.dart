import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/Utils/app_colors.dart';
import '../../Features/Auth/manager/cubit/get_start_cubit.dart';

class CurrentLocationFab extends StatelessWidget {
  const CurrentLocationFab({super.key, required this.cubit});
  final GetStartCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 100.h,
      right:  16.w,
      child: FloatingActionButton.small(
        onPressed:       cubit.getCurrentLocation,
        backgroundColor: Colors.white,
        elevation:       2,
        child: const Icon(Icons.my_location_rounded, color: AppColors.colorprimary),
      ),
    );
  }
}