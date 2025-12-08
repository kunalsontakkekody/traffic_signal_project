import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:injectable/injectable.dart';
import 'package:traffic_light/framework/dependency_injection/inject.dart';
import 'package:traffic_light/framework/repository/traffic_signal/model/traffic_signal_model.dart';
import 'package:traffic_light/ui/utils/const/app_enums.dart';

final ChangeNotifierProvider<TrafficSignalCtrl> trafficSignalCtrl =
    ChangeNotifierProvider<TrafficSignalCtrl>(
      (_) => getIt<TrafficSignalCtrl>(),
    );

@injectable
class TrafficSignalCtrl extends ChangeNotifier {
  Timer get fetchTimer => Timer.periodic(const Duration(seconds: 1), (_) {
    if (trafficSignalList[crtActiveSignalIndex].countDown == 0 &&
        trafficSignalList[crtActiveSignalIndex].status == SignalStatus.green) {
      trafficSignalList[crtActiveSignalIndex].status = SignalStatus.yellow;
      trafficSignalList[crtActiveSignalIndex].countDown = 5;
    } else if (trafficSignalList[crtActiveSignalIndex].countDown == 0 &&
        trafficSignalList[crtActiveSignalIndex].status == SignalStatus.yellow) {
      trafficSignalList[crtActiveSignalIndex].status = SignalStatus.red;
      trafficSignalList[crtActiveSignalIndex].countDown =
          (35 * (selectedSignalLen - 1));
      if (crtActiveSignalIndex == trafficSignalList.length - 1) {
        crtActiveSignalIndex = 0;
      } else {
        crtActiveSignalIndex += 1;
      }
      trafficSignalList[crtActiveSignalIndex].status = SignalStatus.green;
      trafficSignalList[crtActiveSignalIndex].countDown = 30;
    }
    for (TrafficSignalModel data in trafficSignalList) {
      data.countDown -= 1;
    }
    notifyListeners();
  });

  TrafficSignalCtrl() {
    _timer = fetchTimer;
  }

  int selectedSignalLen = 3;

  final List<String> signalLenList = ["3", "4", "6"];

  void signalOnChange(String? signal) {
    if (signal == null) return;
    int? len = int.tryParse(signal.trim());
    if (len == null) return;
    if (_timer.isActive) _timer.cancel();
    trafficSignalList = _fetchRoad(len: len);
    selectedSignalLen = len;
    crtActiveSignalIndex = 0;
    notifyListeners();
    _timer = fetchTimer;
  }

  static List<TrafficSignalModel> _fetchRoad({required int len}) =>
      List.generate(len, (i) {
        if (i == 0) {
          return TrafficSignalModel(
            name: "Road 1",
            countDown: 30,
            status: SignalStatus.green,
          );
        } else {
          return TrafficSignalModel(name: "Road ${i + 1}", countDown: 35 * i);
        }
      });

  int crtActiveSignalIndex = 0;

  List<TrafficSignalModel> trafficSignalList = _fetchRoad(len: 3);

  late Timer _timer;
}
