import 'package:doctor_hunt/core/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

//CR use my script style atoms
class TextStyles {
  static TextStyle joinUs = TextStyle(
    color: AppColors.green,
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
  );
  static TextStyle onBoardingTitle = TextStyle(
    color: Colors.black,
    fontSize: 24.sp,
    fontWeight: FontWeight.w500,
  );
  static TextStyle label = TextStyle(
    fontWeight: FontWeight.w600,
    fontSize: 12.sp,
    color: AppColors.blue,
  );
  static TextStyle textFieldValue = TextStyle(
    fontWeight: FontWeight.w500,
    fontSize: 15.sp,
    color: Colors.black,
  );
}
