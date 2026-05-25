import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

abstract class AppPaddings {
  static EdgeInsets horizontal20 = EdgeInsets.symmetric(horizontal: 20.w);
  static EdgeInsets vertical20 = EdgeInsets.symmetric(vertical: 20.h);
  static EdgeInsets horizontal20Vertical16 = EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h);
  static EdgeInsets horizontal18Vertical8 = EdgeInsets.symmetric(horizontal: 18.w, vertical: 8.h);
  static EdgeInsets all16 = EdgeInsets.all(16.w);
  static EdgeInsets all20 = EdgeInsets.all(20.w);
  static EdgeInsets all24 = EdgeInsets.all(24.w);
  static EdgeInsets padding20 = EdgeInsets.all(20.w);
  static EdgeInsets mainCardPadding = EdgeInsets.all(15.w);
  static EdgeInsets searchFieldPadding = EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h);
}
