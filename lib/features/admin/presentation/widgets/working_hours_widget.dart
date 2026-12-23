import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class WorkingHoursWidget extends StatefulWidget {
  const WorkingHoursWidget({
    super.key,
    this.initialStartTime = '09:00 AM',
    this.initialEndTime = '05:00 PM',
    this.initialSlotDuration = 30,
    required this.onStartTimeChanged,
    required this.onEndTimeChanged,
    required this.onSlotDurationChanged,
  });

  final String initialStartTime;
  final String initialEndTime;
  final int initialSlotDuration;
  final ValueChanged<String> onStartTimeChanged;
  final ValueChanged<String> onEndTimeChanged;
  final ValueChanged<int> onSlotDurationChanged;

  @override
  State<WorkingHoursWidget> createState() => _WorkingHoursWidgetState();
}

class _WorkingHoursWidgetState extends State<WorkingHoursWidget> {
  late String selectedStartTime;
  late String selectedEndTime;
  late int selectedSlotDuration;

  final List<String> timeOptions = [
    for (int i = 1; i <= 12; i++) '${i.toString().padLeft(2, '0')}:00 AM',
    for (int i = 1; i <= 12; i++) '${i.toString().padLeft(2, '0')}:00 PM',
  ];

  final List<int> slotDurationOptions = [15, 30, 45, 60];

  @override
  void initState() {
    super.initState();
    selectedStartTime = timeOptions.contains(widget.initialStartTime)
        ? widget.initialStartTime
        : '09:00 AM';
    selectedEndTime = timeOptions.contains(widget.initialEndTime)
        ? widget.initialEndTime
        : '05:00 PM';
    selectedSlotDuration =
        slotDurationOptions.contains(widget.initialSlotDuration)
            ? widget.initialSlotDuration
            : 30;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(14.r),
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
          Row(
            children: [
              Expanded(
                child: _buildDropdownField<String>(
                  title: 'START TIME',
                  value: selectedStartTime,
                  items: timeOptions,
                  labelBuilder: (item) => item,
                  onChanged: (val) {
                    if (val == null) return;
                    setState(() => selectedStartTime = val);
                    widget.onStartTimeChanged(val);
                  },
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: _buildDropdownField<String>(
                  title: 'END TIME',
                  value: selectedEndTime,
                  items: timeOptions,
                  labelBuilder: (item) => item,
                  onChanged: (val) {
                    if (val == null) return;
                    setState(() => selectedEndTime = val);
                    widget.onEndTimeChanged(val);
                  },
                ),
              ),
            ],
          ),
          SizedBox(height: 12.h),
          _buildDropdownField<int>(
            title: 'SLOT DURATION',
            value: selectedSlotDuration,
            items: slotDurationOptions,
            labelBuilder: (mins) => '$mins Minutes',
            onChanged: (val) {
              if (val == null) return;
              setState(() => selectedSlotDuration = val);
              widget.onSlotDurationChanged(val);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField<T>({
    required String title,
    required T value,
    required List<T> items,
    required String Function(T) labelBuilder,
    required ValueChanged<T?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 10.sp,
            fontWeight: FontWeight.w600,
            color: Colors.grey[500],
          ),
        ),
        SizedBox(height: 6.h),
        Container(
          height: 44.h,
          padding: EdgeInsets.symmetric(horizontal: 12.w),
          decoration: BoxDecoration(
            color: const Color(0xFFF8F9FA),
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              isExpanded: true,
              icon: Icon(
                Icons.keyboard_arrow_down,
                size: 18.r,
                color: Colors.grey,
              ),
              items: items.map((T item) {
                return DropdownMenuItem<T>(
                  value: item,
                  child: Text(
                    labelBuilder(item),
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                );
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }
}
