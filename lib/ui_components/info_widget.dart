import 'package:doctor_hunt/core/models/device_info_model.dart';
import 'package:doctor_hunt/helper_functions/get_device_type.dart';
import 'package:flutter/material.dart';

class InfoWidget extends StatelessWidget {
  final Widget Function(BuildContext context, DeviceInfo deviceInfo) builder;

  const InfoWidget({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        var mediaQuery = MediaQuery.of(context);
        var deviceInfo = DeviceInfo(
          orientation: mediaQuery.orientation,
          deviceType: getDeviceType(mediaQuery),
          screenHeight: mediaQuery.size.height,
          screenWidth: mediaQuery.size.width,
          localHeight: constraints.maxHeight,
          localWidth: constraints.maxWidth,
        );
        return builder(context, deviceInfo);
      },
    );
  }
}
