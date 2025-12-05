import 'package:flutter/cupertino.dart';
import 'package:traffic_light/ui/traffic_signal/traffic_signal_screen.dart';

abstract class ScreenRoutes {
  static final String initialRoute = "/";


  static final GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

  static final Map<String, Widget Function(BuildContext)> routes = {
    initialRoute: (context) => const TrafficSignalScreen(),

  };
}
