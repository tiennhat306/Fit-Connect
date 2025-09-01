import 'package:fitconnect/data/data_sources/local_datasouces/shared_preferences.dart';
import 'package:fitconnect/presentation/module_provider/init_injections.dart';

initAppInjections() {
  sl.registerFactory<AppSharedPreferences>(() => AppSharedPreferences(sl()));
}