import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class AppConstant {
  static late WidgetRef globalRef;

  static void get removeFocus => FocusManager.instance.primaryFocus?.unfocus();
}
