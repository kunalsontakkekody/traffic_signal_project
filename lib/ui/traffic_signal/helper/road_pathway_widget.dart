import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:traffic_light/framework/repository/traffic_signal/model/traffic_signal_model.dart';
import 'package:traffic_light/ui/traffic_signal/helper/my_cache_img_loader.dart';
import 'package:traffic_light/ui/traffic_signal/helper/vertical_signal_tile.dart';

import '../../../framework/controllers/traffic_signal/traffic_signal_ctrl.dart';
import 'horizontal_signal_tile.dart';

class RoadPathwayWidget extends ConsumerWidget {
  const RoadPathwayWidget({super.key});

  Widget _signalPositionWidget({
    required int roadCnt,
    required List<TrafficSignalModel> trafficSignalList,
  }) {
    if (roadCnt == 3) {
      return Column(
        spacing: 20.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          HorizontalSignalTile(trafficSignalModel: trafficSignalList[1]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              VerticalSignalTile(trafficSignalModel: trafficSignalList[0]),
              VerticalSignalTile(trafficSignalModel: trafficSignalList[2]),
            ],
          ),
        ],
      );
    } else if (roadCnt == 4) {
      return Column(
        spacing: 20.h,
        children: [
          HorizontalSignalTile(trafficSignalModel: trafficSignalList[1]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              VerticalSignalTile(trafficSignalModel: trafficSignalList[0]),
              VerticalSignalTile(trafficSignalModel: trafficSignalList[2]),
            ],
          ),
          HorizontalSignalTile(trafficSignalModel: trafficSignalList[3]),
        ],
      );
    } else if (roadCnt == 6) {
      return Column(
        spacing: 20.h,
        mainAxisSize: MainAxisSize.min,
        children: [
          HorizontalSignalTile(trafficSignalModel: trafficSignalList[1]),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              VerticalSignalTile(trafficSignalModel: trafficSignalList[0]),
              VerticalSignalTile(trafficSignalModel: trafficSignalList[2]),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              VerticalSignalTile(trafficSignalModel: trafficSignalList[5]),
              VerticalSignalTile(trafficSignalModel: trafficSignalList[3]),
            ],
          ),
          HorizontalSignalTile(trafficSignalModel: trafficSignalList[4]),
        ],
      );
    }
    return const SizedBox();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final TrafficSignalCtrl ctrlWatch = ref.watch(trafficSignalCtrl);
    return Stack(
      alignment: Alignment.center,
      children: [
        _signalPositionWidget(
          roadCnt: ctrlWatch.selectedSignalLen,
          trafficSignalList: ctrlWatch.trafficSignalList,
        ),
        MyCacheImgLoader(
          imgUrl:
              "https://cdni.iconscout.com/illustration/premium/thumb/traffic-police-blowing-whistle-illustration-svg-download-png-2425174.png",
          height: 100.h,
          width: 100.w,
        ),
      ],
    );
  }
}
