import 'package:traffic_light/ui/utils/const/app_enums.dart';

class TrafficSignalModel {
  final String name;
  SignalStatus status;
  int countDown;

  TrafficSignalModel({
    required this.name,
    this.status = SignalStatus.red,
    required this.countDown,
  });
}
