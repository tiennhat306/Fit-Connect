import 'package:dartz/dartz.dart';
import 'package:fitconnect/domain/entities/failure.dart';
import 'package:fitconnect/domain/entities/user_entity.dart';
import 'package:fitconnect/domain/repositories/authorization_repository.dart';
import 'package:fitconnect/data/models/auth/auth_request_model.dart';

class AuthorizationUsecase {
  final AuthorizationRepository authorizationRepository;

  AuthorizationUsecase(this.authorizationRepository);

  Future<Either<Failure, UserEntity>> login(
      String email, String password, bool rememberMe) {
    return authorizationRepository.login(email, password, rememberMe);
  }

  Future<Either<Failure, UserEntity>> register(
      String email, String password, String nickname, String fullName) {
    return authorizationRepository.register(
        email, password, nickname, fullName);
  }

  Future<Either<Failure, String>> getOtp() {
    return authorizationRepository.getOtp();
  }

  Future<Either<Failure, UserEntity>> logout() {
    return authorizationRepository.logout();
  }

  Future<Either<Failure, String>> verifyRegister(
      VerifyRegisterRequestModel request) {
    return authorizationRepository.verifyRegister(request);
  }
}
