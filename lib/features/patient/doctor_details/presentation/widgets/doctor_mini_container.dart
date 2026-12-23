import 'package:doctor_hunt/features/patient/doctor_details/presentation/widgets/favorite_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorMiniContainer extends StatelessWidget {
  const DoctorMiniContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      height: 88.h,
      padding: EdgeInsets.all(10.h),
      child: Row(
        children: [
          Container(color: Colors.amber, width: 71.w),
          SizedBox(width: 9.w),
          Column(
            children: [
              Text(
                'Dr.shady Anwar',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 3.h),
              Text(
                'Dr.shady Anwar',
                style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.w400),
              ),
              SizedBox(height: 5.h),
            ],
          ),
          SizedBox(width: 57.w),
          FavoriteButton(),
        ],
      ),
    );
  }
}
