import 'package:doctor_hunt/core/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class FavoriteDoctorCard extends StatelessWidget {
  const FavoriteDoctorCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180.h,

      width: 160.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6.r),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.20),
            blurRadius: 12.r,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: EdgeInsets.all(8.r),
      child: Column(
        children: [
          Row(
            children: [
              Spacer(),
              IconButton(
                padding: EdgeInsets.zero,
                onPressed: () {},
                constraints: const BoxConstraints(),
                icon: Icon(Icons.heart_broken, size: 17.r),
              ),
            ],
          ),
          CircleAvatar(radius: 42.r, backgroundColor: Colors.amber),
          SizedBox(height: 11.h),
          Text(
            'Dr.Shouey',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15.sp,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Specalist Cardiology',
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
              color: AppColors.green,
            ),
          ),
        ],
      ),
    );
  }
}
