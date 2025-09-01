import 'package:fitconnect/data/data_sources/dio_network/dio_network.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/user_api_implement.dart';
import 'package:fitconnect/data/repository_implement/user_repo_impl.dart';
import 'package:fitconnect/domain/repositories/user_repository.dart';
import 'package:fitconnect/domain/usecases/user_usecase.dart';
import 'package:fitconnect/presentation/blocs/UserBloc/user_bloc.dart';
import 'package:fitconnect/presentation/module_provider/init_injections.dart';

initUserInjections() {
  sl.isRegistered<UserApiImplement>() ? sl.get<UserApiImplement>() : sl.registerSingleton(UserApiImplement(DioNetwork.appAPI));
  sl.registerSingleton<UserRepository>(UserRepositoryImplement(sl()));
  sl.registerSingleton<UserUsecase>(UserUsecase(sl()));

  sl.registerFactory<UserBloc>(() => UserBloc(sl()));
}