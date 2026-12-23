import 'package:buttons_tabbar/buttons_tabbar.dart';
import 'package:doctor_hunt/core/widgets/custom_doctor_details_appbar.dart';
import 'package:doctor_hunt/core/widgets/custom_scaffold.dart';
import 'package:doctor_hunt/enum/appointment_status.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/admin_custom_scaffold.dart';
import 'package:doctor_hunt/features/patient/appointments/data/models/appoinmtent_model.dart';
import 'package:doctor_hunt/features/patient/appointments/presentation/widgets/appointment_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppointmentsPage extends StatelessWidget {
  AppointmentsPage({
    super.key,
    required this.isAdmin,
    this.onCancel,
    this.onComplete,
  });

  final bool isAdmin;
  final List<AppointmentModel> appointments = [
    AppointmentModel(
      id: '1',
      doctorId: 'doc_1',
      doctorName: 'Ahmed Ali',
      doctorSpecialty: 'Cardiologist',
      patientId: 'pat_1',
      patientName: 'Maya Patel',
      date: DateTime(2026, 12, 25),
      timeSlot: '10:00 AM',
      price: 300.0,
      clinicAddress: 'Central Clinic',
      status: AppointmentStatus.upcoming,
    ),
    AppointmentModel(
      id: '2',
      doctorId: 'doc_2',
      doctorName: 'Sara Mohamed',
      doctorSpecialty: 'Dentist',
      patientId: 'pat_2',
      patientName: 'James Wilson',
      date: DateTime(2026, 12, 26),
      timeSlot: '02:00 PM',
      price: 250.0,
      clinicAddress: 'Smile Care Center',
      status: AppointmentStatus.upcoming,
    ),
    AppointmentModel(
      id: '3',
      doctorId: 'doc_3',
      doctorName: 'Mostafa Hassan',
      doctorSpecialty: 'Orthopedic',
      patientId: 'pat_3',
      patientName: 'Olivia Martin',
      date: DateTime(2026, 12, 20),
      timeSlot: '11:30 AM',
      price: 400.0,
      clinicAddress: 'City Hospital',
      status:
          AppointmentStatus.completed, // أو completed لو عدّلتِ اسم الـ enum
    ),
    AppointmentModel(
      id: '4',
      doctorId: 'doc_1',
      doctorName: 'Ahmed Ali',
      doctorSpecialty: 'Cardiologist',
      patientId: 'pat_4',
      patientName: 'Ethan Brooks',
      date: DateTime(2026, 12, 18),
      timeSlot: '04:00 PM',
      price: 300.0,
      clinicAddress: 'Central Clinic',
      status: AppointmentStatus.cancelled,
    ),
  ];
  final void Function(AppointmentModel appointment)? onCancel;
  final void Function(AppointmentModel appointment)? onComplete;

  @override
  Widget build(BuildContext context) {
    final upcoming = appointments
        .where((item) => item.status == AppointmentStatus.upcoming)
        .toList();
    final completed = appointments
        .where((item) => item.status == AppointmentStatus.completed)
        .toList();
    final cancelled = appointments
        .where((item) => item.status == AppointmentStatus.cancelled)
        .toList();

    final content = DefaultTabController(
      length: 3,
      child: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 16.h),
            ButtonsTabBar(
              backgroundColor: const Color(0xFF0EBE7F), // Figma Green
              unselectedBackgroundColor: const Color(0xFFF2F4F7),
              unselectedLabelStyle: TextStyle(
                color: Colors.grey[600],
                fontSize: 13.sp,
                fontWeight: FontWeight.w500,
              ),
              labelStyle: TextStyle(
                color: Colors.white,
                fontSize: 13.sp,
                fontWeight: FontWeight.bold,
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 20.w),
              radius: 20.r,
              tabs: const [
                Tab(text: "Upcoming"),
                Tab(text: "Completed"),
                Tab(text: "Cancelled"),
              ],
            ),
            SizedBox(height: 16.h),
            Expanded(
              child: TabBarView(
                children: [
                  _buildAppointmentsList(upcoming),
                  _buildAppointmentsList(completed),
                  _buildAppointmentsList(cancelled),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    if (isAdmin) {
      return AdminCustomScaffold(
        appBar: CustomDoctorDetailsAppbar(title: 'Appointments'),
        body: content,
      );
    }

    return CustomScaffold(
      appBar: CustomDoctorDetailsAppbar(title: 'Appointments'),
      body: content,
    );
  }

  Widget _buildAppointmentsList(List<AppointmentModel> items) {
    if (items.isEmpty) {
      return const Center(child: Text('No appointments'));
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final appointment = items[index];
        return Padding(
          padding: EdgeInsets.only(bottom: 12.h),
          child: AppointmentContainer(
            appointmentModel: appointment,
            onCancel: onCancel == null ? null : () => onCancel!(appointment),
            onComplete:
                onComplete == null ? null : () => onComplete!(appointment),
          ),
        );
      },
    );
  }
}
