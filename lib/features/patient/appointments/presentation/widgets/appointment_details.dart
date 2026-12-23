import 'package:doctor_hunt/core/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppointmentDetails extends StatelessWidget {
  const AppointmentDetails({
    super.key,
    S,
    required this.title,
    required this.details,
  });
  final String title;
  final String details;
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 30.h,
      child: Row(
        children: [
          Container(height: 28.h, width: 28.w, color: AppColors.lighGreen),
          SizedBox(width: 7.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: Color(0xFF858EA9),
                  fontSize: 9.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                details,
                style: TextStyle(
                  color: Color(0xFF333333),
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
