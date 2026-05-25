import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled3/Core/Wediget/custom_svg_wrapper.dart';
import '../../../../../Core/Utils/app_assets_dart.dart';
import '../../Features/Auth/manager/cubit/get_start_cubit.dart';
import 'dafault_text_field.dart';

class TopSearchBar extends StatelessWidget {
  const TopSearchBar({super.key, required this.cubit});
  final GetStartCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0, left: 0, right: 0,
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          child: CustomTextField(
            controller: cubit.nameController,
            hintText:   'Enter your name',
          ),
        ),
      ),
    );
  }
}