library;

import 'package:doctor_hunt/core/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:easy_date_timeline/easy_date_timeline.dart';
import 'package:intl/intl.dart';

class Days extends StatefulWidget {
  const Days({super.key});

  @override
  State<Days> createState() => _DaysState();
}

class _DaysState extends State<Days> {
  DateTime selectedDate = DateTime.now();

  final List<int> slots = [0, 9, 5, 7, 3, 8, 4];

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();

    return EasyDateTimeLinePicker.itemBuilder(
      firstDate: today,
      lastDate: today.add(const Duration(days: 6)),
      focusedDate: selectedDate,
      headerOptions: const HeaderOptions(headerType: HeaderType.none),
      itemExtent: 130.w,
      timelineOptions: TimelineOptions(height: 60.h),
      itemBuilder: (context, date, isSelected, isDisabled, isToday, onTap) {
        final index = date.difference(today).inDays;
        final numberOfSlots = slots[index];

        return GestureDetector(
          onTap: onTap,
          child: Container(
            height: 50.h,
            width: 130.w,
            padding: EdgeInsets.all(9.r),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.green : Colors.transparent,
              borderRadius: BorderRadius.circular(4.r),
            ),
            child: Column(
              children: [
                Text(
                  isToday
                      ? 'Today, ${date.day} ${DateFormat('MMM').format(date)}'
                      : '${DateFormat('EEE').format(date)}, ${date.day} ${DateFormat('MMM').format(date)}',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: isSelected ? Colors.white : Colors.black,
                  ),
                ),

                SizedBox(height: 4.h),

                Text(
                  numberOfSlots == 0
                      ? 'No slots available'
                      : '$numberOfSlots slots available',
                  style: TextStyle(
                    fontSize: 10.sp,
                    fontWeight: FontWeight.w400,
                    color: isSelected ? Colors.white : const Color(0xFF677294),
                  ),
                ),
              ],
            ),
          ),
        );
      },

      onDateChange: (date) {
        setState(() {
          selectedDate = date;
        });
      },
    );
  }
}
