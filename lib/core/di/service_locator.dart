

import 'package:get_it/get_it.dart';
import 'package:projet_app/core/router/app_router.dart';
import 'package:projet_app/features/tasks/presentation/blocs/bloc/switch_theme_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // find and instanciate AppRouter
  sl.registerLazySingleton(() => AppRouter());
 // Register SwitchThemeBloc
  sl.registerFactory(() => SwitchThemeBloc());

}