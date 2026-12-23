import 'package:doctor_hunt/core/themes/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkingDaysWidget extends StatefulWidget {
  const WorkingDaysWidget({
    super.key,
    this.initialSelectedDays = const ['Mon', 'Tue', 'Wed', 'Thu', 'Fri'],
    required this.onChanged,
  });

  final List<String> initialSelectedDays;
  final ValueChanged<List<String>> onChanged;

  @override
  State<WorkingDaysWidget> createState() => _WorkingDaysWidgetState();
}

class _WorkingDaysWidgetState extends State<WorkingDaysWidget> {
  static const List<MapEntry<String, String>> _days = [
    MapEntry('Mon', 'Monday'),
    MapEntry('Tue', 'Tuesday'),
    MapEntry('Wed', 'Wednesday'),
    MapEntry('Thu', 'Thursday'),
    MapEntry('Fri', 'Friday'),
    MapEntry('Sat', 'Saturday'),
    MapEntry('Sun', 'Sunday'),
  ];

  late final Map<String, bool> _dayStates;

  @override
  void initState() {
    super.initState();
    final initialSet = widget.initialSelectedDays.toSet();
    _dayStates = {
      for (final entry in _days) entry.key: initialSet.contains(entry.key),
    };
  }

  void _toggleDay(String code, bool isActive) {
    setState(() {
      _dayStates[code] = isActive;
    });

    final selected = [
      for (final entry in _days)
        if (_dayStates[entry.key] == true) entry.key,
    ];
    widget.onChanged(selected);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16.r),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final entry in _days)
            DaysSlot(
              title: entry.value,
              isActive: _dayStates[entry.key] ?? false,
              onChanged: (val) => _toggleDay(entry.key, val),
            ),
        ],
      ),
    );
  }
}

class DaysSlot extends StatelessWidget {
  const DaysSlot({
    super.key,
    required this.title,
    required this.isActive,
    required this.onChanged,
  });

  final String title;
  final bool isActive;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.h,
      width: double.infinity,
      child: Row(
        children: [
          Container(
            height: 28.h,
            width: 28.w,
            decoration: BoxDecoration(
              color: AppColors.lighGreen,
              borderRadius: BorderRadius.circular(6.r),
            ),
            child: Icon(
              Icons.calendar_month_outlined,
              size: 14.r,
              color: AppColors.green,
            ),
          ),
          SizedBox(width: 10.w),
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 12.sp,
              color: Colors.black,
            ),
          ),
          const Spacer(),
          Transform.scale(
            scale: 0.75,
            child: Switch(
              value: isActive,
              activeTrackColor: AppColors.darkGreen,
              activeThumbColor: Colors.white,
              inactiveTrackColor: Colors.grey.shade300,
              inactiveThumbColor: Colors.white,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}