import 'package:doctor_hunt/core/widgets/custom_doctor_details_appbar.dart';
import 'package:doctor_hunt/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/features/common/onboarding/widgets/get_started_button.dart';
import 'package:doctor_hunt/features/patient/doctor_details/presentation/widgets/day_slot.dart';
import 'package:doctor_hunt/features/patient/doctor_details/presentation/widgets/doctor_mini_container.dart';
import 'package:doctor_hunt/features/patient/doctor_details/presentation/widgets/time_slot.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SelectTimePage extends StatelessWidget {
  const SelectTimePage({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      appBar: const CustomDoctorDetailsAppbar(title: 'Select Time'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            SizedBox(height: 68.h),

            DoctorMiniContainer(),
            SizedBox(height: 24.h),
            Days(),
            TimeSlotsSection(),
            GetStartedButton(onTap: () {}, title: 'Confirm'),
          ],
        ),
      ),
    );
  }
}
