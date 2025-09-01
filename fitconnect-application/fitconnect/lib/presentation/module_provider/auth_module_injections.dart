import 'package:fitconnect/data/data_sources/remote_datasources/auth_api_implement.dart';
import 'package:fitconnect/data/data_sources/dio_network/dio_network.dart';
import 'package:fitconnect/data/repository_implement/authorization_repo_impl.dart';
import 'package:fitconnect/domain/repositories/authorization_repository.dart';
import 'package:fitconnect/domain/usecases/authorization_usecase.dart';
import 'package:fitconnect/presentation/blocs/AuthBloc/auth_bloc.dart';
import 'package:fitconnect/presentation/module_provider/init_injections.dart';

initAuthInjections() {
  sl.registerSingleton(AuthApiImplement(DioNetwork.appAPI));
  sl.registerSingleton<AuthorizationRepository>(AuthorizationRepositoryImplement(sl()));
  sl.registerSingleton<AuthorizationUsecase>(AuthorizationUsecase(sl()));

  sl.registerFactory<AuthorizationBloc>(() => AuthorizationBloc(sl()));
}