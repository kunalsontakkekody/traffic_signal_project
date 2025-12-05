import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:traffic_light/framework/dependency_injection/inject.config.dart';

final GetIt getIt = GetIt.instance;

@InjectableInit(
  initializerName: 'initGetIt',
  asExtension: true,
  preferRelativeImports: true,
)
Future<void> configureDependencies({required String environment}) async =>
    await getIt.initGetIt(environment: environment);
