import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../framework/repository/traffic_signal/model/traffic_signal_model.dart';
import 'common_signal_light_widget.dart';

class VerticalSignalTile extends StatelessWidget {
  final TrafficSignalModel trafficSignalModel;

  const VerticalSignalTile({super.key, required this.trafficSignalModel});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 10.h,
          children: [
            Text(trafficSignalModel.name),
            Column(
              spacing: 10.h,
              children: List.generate(3, (i) {
                return CommonSignalLightWidget(
                  status: trafficSignalModel.status,
                  signalIndex: i,
                );
              }),
            ),
            Text(trafficSignalModel.countDown.toString()),
          ],
        ),
      ),
    );
  }
}
