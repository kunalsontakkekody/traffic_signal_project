import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:traffic_light/ui/utils/const/app_enums.dart';

class CommonSignalLightWidget extends StatelessWidget {
  final SignalStatus status;
  final int signalIndex;

  const CommonSignalLightWidget({
    super.key,
    required this.status,
    required this.signalIndex,
  });

  Color get statusLight {
    if (signalIndex == 0 && status == SignalStatus.red) {
      return Colors.red;
    } else if (signalIndex == 1 && status == SignalStatus.yellow) {
      return Colors.yellow;
    } else if (signalIndex == 2 && status == SignalStatus.green) {
      return Colors.green;
    }
    return Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      height: 30.h,
      width: 30.w,
      duration: const Duration(milliseconds: 400),
      decoration: BoxDecoration(
        color: statusLight,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.grey, width: 1.w),
      ),
    );
  }
}
