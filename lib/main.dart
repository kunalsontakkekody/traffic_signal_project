import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:injectable/injectable.dart';
import 'package:traffic_light/ui/routing/screen_routes.dart';
import 'package:traffic_light/ui/utils/const/app_constant.dart';
import 'package:traffic_light/ui/utils/theme/app_colors.dart';
import 'package:traffic_light/ui/utils/widgets/app_snack_bar.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'framework/dependency_injection/inject.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies(environment: Environment.dev);
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  WakelockPlus.enable();
  runApp(const ProviderScope(child: MyApp()));
  WakelockPlus.disable();
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    AppConstant.globalRef = ref;
    return ScreenUtilInit(
      designSize: const Size(375, 815),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          scaffoldMessengerKey: AppSnackBar.snackBarKey,
          theme: ThemeData(
            primaryColor: AppColors.primaryLightColor,
            scaffoldBackgroundColor: AppColors.scaffoldBgColor,
            dividerColor: AppColors.dividerColor1,
          ),
          routes: ScreenRoutes.routes,
          initialRoute: ScreenRoutes.initialRoute,
          navigatorKey: ScreenRoutes.navKey,
        );
      },
    );
  }
}
