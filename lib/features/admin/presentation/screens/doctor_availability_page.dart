import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:doctor_hunt/core/utils/text_styles.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/admin_custom_scaffold.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/doctor_row.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/working_days_widget.dart';
import 'package:doctor_hunt/features/admin/presentation/widgets/working_hours_widget.dart';
import 'package:doctor_hunt/features/common/onboarding/widgets/get_started_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class DoctorAvailabilityPage extends StatefulWidget {
  const DoctorAvailabilityPage({super.key, required this.doctorId});
  final String doctorId;

  @override
  State<DoctorAvailabilityPage> createState() => _DoctorAvailabilityPageState();
}

class _DoctorAvailabilityPageState extends State<DoctorAvailabilityPage> {
  List<String> selectedDays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'];
  String startTime = '09:00 AM';
  String endTime = '05:00 PM';
  int slotDuration = 30;
  bool isSaving = false;

  Future<void> _saveAvailability() async {
    if (widget.doctorId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Missing doctor ID')),
      );
      return;
    }

    if (selectedDays.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select at least one working day')),
      );
      return;
    }

    setState(() => isSaving = true);
    try {
      await FirebaseFirestore.instance
          .collection('doctors')
          .doc(widget.doctorId)
          .set(
        {
          'availability': {
            'availableDays': selectedDays,
            'startTime': startTime,
            'endTime': endTime,
            'slotDuration': slotDuration,
          },
        },
        SetOptions(merge: true),
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Availability saved successfully')),
      );
      context.pop(true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to save availability: $e')),
      );
    } finally {
      if (mounted) setState(() => isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AdminCustomScaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const DoctorRow(),
            SizedBox(height: 14.h),
            Text('Working Days', style: TextStyles.textFieldValue),
            SizedBox(height: 8.h),
            WorkingDaysWidget(
              initialSelectedDays: selectedDays,
              onChanged: (days) => selectedDays = days,
            ),
            SizedBox(height: 14.h),
            Text('Working Hours', style: TextStyles.textFieldValue),
            SizedBox(height: 14.h),
            WorkingHoursWidget(
              initialStartTime: startTime,
              initialEndTime: endTime,
              initialSlotDuration: slotDuration,
              onStartTimeChanged: (val) => startTime = val,
              onEndTimeChanged: (val) => endTime = val,
              onSlotDurationChanged: (val) => slotDuration = val,
            ),
            SizedBox(height: 14.h),
            Center(
              child: isSaving
                  ? const CircularProgressIndicator()
                  : GetStartedButton(
                      onTap: _saveAvailability,
                      title: 'Save Availability',
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
