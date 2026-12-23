import 'package:doctor_hunt/enum/appointment_status.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/logout_button.dart';
import 'package:doctor_hunt/features/patient/appointments/data/models/appoinmtent_model.dart';
import 'package:doctor_hunt/features/patient/appointments/presentation/widgets/appointment_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppointmentContainer extends StatelessWidget {
  const AppointmentContainer(
      {super.key,
      required this.appointmentModel,
      this.onCancel,
      this.onComplete});
  final AppointmentModel appointmentModel;
  final VoidCallback? onCancel;
  final VoidCallback? onComplete;
  String _formatDate(DateTime date) {
    final year = date.year.toString().padLeft(4, '0');
    final month = date.month.toString().padLeft(2, '0');
    final day = date.day.toString().padLeft(2, '0');
    return '$day/$month/$year';
  }

  @override
  Widget build(BuildContext context) {
    final isUpcoming = appointmentModel.status == AppointmentStatus.upcoming;
    return Container(
      color: Colors.white,
      padding: EdgeInsets.all(12.r),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(height: 66.h, width: 66.w, color: Colors.red),
              SizedBox(width: 10.w),
              Column(
                children: [
                  SizedBox(height: 14.h),
                  Text(
                    "Dr.${appointmentModel.doctorName}",
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 5.h),
                  Text(
                    appointmentModel.doctorSpecialty,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
              SizedBox(width: 10.w),
            ],
          ),
          SizedBox(height: 10.h),
          Container(
            width: double.infinity,
            height: 1,
            color: Color(0xFFEEF0F4),
          ),
          SizedBox(height: 10.h),
          Row(
            children: [
              Expanded(
                flex: 4,
                child: AppointmentDetails(
                  title: 'Date',
                  details: _formatDate(appointmentModel.date),
                ),
              ),
              Expanded(
                flex: 4,
                child: AppointmentDetails(
                  title: "Time",
                  details: appointmentModel.timeSlot,
                ),
              ),
              Expanded(
                flex: 2,
                child: AppointmentDetails(
                    title: "Fee", details: appointmentModel.price.toString()),
              )
            ],
          ),
          SizedBox(height: 8.h),
          SizedBox(height: 10.h),
          if (isUpcoming)
            Row(
              children: [
                if (onCancel != null)
                  Expanded(
                    child: LogoutButton(onTap: onCancel!, title: 'Cancel'),
                  ),
                if (onCancel != null && onComplete != null)
                  SizedBox(width: 8.w),
                if (onComplete != null)
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onComplete,
                      child: const Text('Mark as Completed'),
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
