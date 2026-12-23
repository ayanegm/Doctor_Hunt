import 'package:doctor_hunt/core/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TimeSlotsSection extends StatefulWidget {
  const TimeSlotsSection({super.key});

  @override
  State<TimeSlotsSection> createState() => _TimeSlotsSectionState();
}

class _TimeSlotsSectionState extends State<TimeSlotsSection> {
  // Track the currently selected time slot
  String? selectedTime = '2:00 PM';

  final List<String> afternoonSlots = [
    '1:00 PM',
    '1:30 PM',
    '2:00 PM',
    '2:30 PM',
    '3:00 PM',
    '3:30 PM',
    '4:00 PM',
  ];

  final List<String> eveningSlots = [
    '5:00 PM',
    '5:30 PM',
    '6:00 PM',
    '6:30 PM',
    '7:00 PM',
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        Text(
          'Afternoon ${afternoonSlots.length} slots',
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF09051C),
          ),
        ),
        SizedBox(height: 12.h),

        // Grid of Afternoon Slots
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: afternoonSlots.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4, // 4 items per row as seen in Figma
            crossAxisSpacing: 10.w,
            mainAxisSpacing: 10.h,
            childAspectRatio:
                76 /
                40, // Match the dimensions from Figma (Width: 76, Height: 40)
          ),
          itemBuilder: (context, index) {
            final time = afternoonSlots[index];
            final isSelected = selectedTime == time;

            return GestureDetector(
              onTap: () {
                setState(() {
                  selectedTime = time;
                });
              },
              child: Container(
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.green : Colors.transparent,
                  border: Border.all(
                    color: isSelected
                        ? AppColors.green
                        : const Color(0xFF0066FF).withOpacity(
                            0.3,
                          ), // adjust border color to match your theme
                  ),
                  borderRadius: BorderRadius.circular(6.r),
                ),
                child: Text(
                  time,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : const Color(0xFF677294),
                  ),
                ),
              ),
            );
          },
        ),

        SizedBox(height: 20.h),

        // You can repeat the same structure or extract it into a reusable widget for Evening slots
      ],
    );
  }
}
