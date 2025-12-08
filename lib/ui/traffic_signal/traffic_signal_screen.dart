import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:traffic_light/framework/controllers/traffic_signal/traffic_signal_ctrl.dart';
import 'package:traffic_light/ui/traffic_signal/helper/horizontal_signal_tile.dart';
import 'package:traffic_light/ui/traffic_signal/helper/road_pathway_widget.dart';
import 'package:traffic_light/ui/traffic_signal/helper/vertical_signal_tile.dart';
import 'package:traffic_light/ui/utils/widgets/common_drop_down_form_field_button.dart';

class TrafficSignalScreen extends ConsumerStatefulWidget {
  const TrafficSignalScreen({super.key});

  @override
  ConsumerState<TrafficSignalScreen> createState() =>
      _TrafficSignalScreenState();
}

class _TrafficSignalScreenState extends ConsumerState<TrafficSignalScreen> {
  @override
  Widget build(BuildContext context) {
    final TrafficSignalCtrl ctrlWatch = ref.watch(trafficSignalCtrl);
    return Scaffold(
      appBar: AppBar(title: Text("Traffic light")),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        child: SingleChildScrollView(
          child: Column(
            spacing: 20.h,
            children: [
              CommonDropDownFormFieldButton(
                selectedItem: ctrlWatch.selectedSignalLen.toString(),
                itemList: ctrlWatch.signalLenList,
                onChange: ctrlWatch.signalOnChange,
              ),
              const RoadPathwayWidget(),
            ],
          ),
          // : Column(
          //     spacing: 20.h,
          //     crossAxisAlignment: CrossAxisAlignment.center,
          //     children: [
          //       CommonDropDownFormFieldButton(
          //         selectedItem: ctrlWatch.selectedSignalLen.toString(),
          //         itemList: ctrlWatch.signalLenList,
          //         onChange: ctrlWatch.signalOnChange,
          //       ),
          //       HorizontalSignalTile(
          //         trafficSignalModel: ctrlWatch.trafficSignalList[0],
          //       ),
          //       Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //           VerticalSignalTile(
          //             trafficSignalModel: ctrlWatch.trafficSignalList[1],
          //           ),
          //           VerticalSignalTile(
          //             trafficSignalModel: ctrlWatch.trafficSignalList[2],
          //           ),
          //         ],
          //       ),
          //       if (ctrlWatch.selectedSignalLen == 4)
          //         HorizontalSignalTile(
          //           trafficSignalModel: ctrlWatch.trafficSignalList[3],
          //         )
          //       else if (ctrlWatch.selectedSignalLen == 6)
          //         Column(
          //           spacing: 20.h,
          //           children: [
          //             Row(
          //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //               children: [
          //                 VerticalSignalTile(
          //                   trafficSignalModel:
          //                       ctrlWatch.trafficSignalList[3],
          //                 ),
          //                 VerticalSignalTile(
          //                   trafficSignalModel:
          //                       ctrlWatch.trafficSignalList[4],
          //                 ),
          //               ],
          //             ),
          //             HorizontalSignalTile(
          //               trafficSignalModel: ctrlWatch.trafficSignalList[5],
          //             ),
          //           ],
          //         ),
          //     ],
          //   ),
        ),
      ),
    );
  }
}
