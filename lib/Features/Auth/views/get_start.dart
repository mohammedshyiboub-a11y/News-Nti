import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Core/Wediget/dafault_Btn.dart';
import '../../../Core/Wediget/map.dart';
import '../../../Core/Wediget/top_search.dart';
import '../../../../../Core/helper/navigator.dart';
import '../../../../../Core/Utils/app_colors.dart';
import '../../../../../Core/Utils/app_sizes.dart';
import '../../../../../Core/app_paddings/app_padding.dart';
import '../../../../../Core/app_border/app_border.dart';

import '../../Home/Home Screen/views/Home_view.dart';
import '../manager/cubit/get_start_cubit.dart';
import '../manager/state/get_start_state.dart';

class GetStartView extends StatelessWidget {
  const GetStartView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => GetStartCubit()..getCurrentLocation(),
      child: Scaffold(
        body: BlocConsumer<GetStartCubit, GetStartState>(
          listener: _listener,
          builder: (context, state) {
            final cubit = GetStartCubit.get(context);
            return Stack(
              alignment: Alignment.bottomCenter,
              children: [
                MapLayer(cubit: cubit),
                TopSearchBar(cubit: cubit),
                _CurrentLocationFab(cubit: cubit),
                _BottomButton(cubit: cubit, state: state),
              ],
            );
          },
        ),
      ),
    );
  }

  void _listener(BuildContext context, GetStartState state) {
    if (state is GetStartSuccessState) {
      final cubit = GetStartCubit.get(context);
      MyNavigator.goTo(
        context,
        HomeView(
          userName: cubit.nameController.text,
          city: cubit.cityName,
        ),
        type: NavigatorType.pushReplacement,
      );
    } else if (state is GetStartErrorState) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.error),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
          margin: AppPaddings.all16,
          shape: RoundedRectangleBorder(
            borderRadius: AppBorders.radius12,
          ),
        ),
      );
    }
  }
}

class _BottomButton extends StatelessWidget {
  const _BottomButton({required this.cubit, required this.state});
  final GetStartCubit cubit;
  final GetStartState state;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: AppPaddings.horizontal20Vertical16,
        child: state is GetStartLoadingState
            ? const Center(child: CircularProgressIndicator())
            : CustomBtn(
          width: double.infinity,
          text: 'Get Started',
          onTap: cubit.submitUserData,
        ),
      ),
    );
  }
}

class _CurrentLocationFab extends StatelessWidget {
  const _CurrentLocationFab({required this.cubit});
  final GetStartCubit cubit;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 100.h,
      right: 16.w,
      child: FloatingActionButton.small(
        onPressed: cubit.getCurrentLocation,
        backgroundColor: Colors.white,
        elevation: 2,
        child: const Icon(Icons.my_location_rounded, color: AppColors.colorprimary),
      ),
    );
  }
}