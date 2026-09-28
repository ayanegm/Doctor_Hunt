import 'package:doctor_hunt/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/features/patient/doctor_details/presentation/widgets/doctor_card.dart';
import 'package:doctor_hunt/features/common/onboarding/widgets/get_started_button.dart';
import 'package:doctor_hunt/core/widgets/custom_text_field.dart';
import 'package:doctor_hunt/core/widgets/department_title_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class DoctorAppointmentScreen01 extends StatefulWidget {
  const DoctorAppointmentScreen01({super.key});

  @override
  State<DoctorAppointmentScreen01> createState() =>
      _DoctorAppointmentScreen01State();
}

class _DoctorAppointmentScreen01State extends State<DoctorAppointmentScreen01> {
  late final TextEditingController contactNumber;
  late final TextEditingController patientName;
  @override
  void initState() {
    super.initState();

    patientName = TextEditingController();
    contactNumber = TextEditingController();
  }

  @override
  void dispose() {
    patientName.dispose();
    contactNumber.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final screenHeight = MediaQuery.sizeOf(context).height;

    return CustomScaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05,
                vertical: screenHeight * 0.02,
              ),
              child: Row(
                children: [
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 0.048 * screenWidth,
                      ),
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.04),
                  Text(
                    'Appointment',
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ],
              ),
            ),
            DoctorProfileCard(),
            SizedBox(height: 30.h),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  DepartmentTitleWidget(hintText: 'Appointment For'),
                  SizedBox(height: 20.h),

                  CustomTextField(
                    hintText: 'Patient Name',
                    isPassword: false,
                    controller: patientName,
                  ),
                  SizedBox(height: 18.h),

                  CustomTextField(
                    hintText: 'Contact Number',
                    isPassword: false,
                    controller: contactNumber,
                  ),
                  SizedBox(height: 25.h),
                  DepartmentTitleWidget(hintText: 'Who is this patient?'),
                  SizedBox(height: 20.h),
                  GetStartedButton(onTap: () {}, title: 'Next'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
