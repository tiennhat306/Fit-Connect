import 'dart:math';

import 'package:dio/dio.dart';
import 'package:fitconnect/data/constant/endpoints.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database_provider.dart';
import 'package:fitconnect/data/models/auth/auth_request_model.dart';
import 'package:fitconnect/data/models/auth/auth_response_model.dart';
import 'package:fitconnect/data/models/user/user_response_model.dart';

class AuthApiImplement {
  final Dio dio;
  final AppDatabase _db = dbProvider.database;

  AuthApiImplement(this.dio);

  // Fake api call and returning fake data
  Future<AuthResponseModel> login(String email, String password) async {
    try {
      final response = await dio.post(
        ApiEndpoints.login,
        data: {
          'email': email,
          'password': password,
        },
      );

      if (response.statusCode == 200) {
        try {
          await _db.upserLogin(1, email, password);
        }
        catch (e) {
          
          logger.f('Cannot save login info to local database: $e');
        }
      }

      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message']);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<GetUserDetailResponseModel> register(String email, String password, String nickname, String fullName) async {
    try {
      final response = await dio.post(
        ApiEndpoints.register,
        data: {
          'email': email,
          'password': password,
          'nickname': nickname,
          'fullName': fullName,
        },
      );

      return GetUserDetailResponseModel.fromJson({
        'id': 1,
      });
    } on DioException catch (e) {
      throw Exception(e.response?.data['message']);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<String> verifyRegister(VerifyRegisterRequestModel request) async {
    try {
      final response = await dio.post(
        ApiEndpoints.verifyRegister,
        data: request.toJson(),
      );

      return response.data['message'];
    } on DioException catch (e) {
      throw Exception(e.response?.data['message']);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<GetUserDetailResponseModel> resetPassword(ResetPasswordRequestModel request) async {
    try {
      final response = await dio.post(
        ApiEndpoints.resetPassword,
        data: request.toJson(),
      );

      return GetUserDetailResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message']);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<GetUserDetailResponseModel> confirmResetPassword(ResetPasswordRequestModel request) async {
    try {
      final response = await dio.post(
        ApiEndpoints.resetPassword,
        data: request.toJson(),
      );

      return GetUserDetailResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw Exception(e.response?.data['message']);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<String> refreshToken() async {
    try {
      final response = await dio.post(
        ApiEndpoints.refreshToken,
      );

      return response.data['token'];
    } on DioException catch (e) {
      throw Exception(e.response?.data['message']);
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<String> getOtp() async {
    // Generate a random 6-digit OTP
    final random = Random();
    return (100000 + random.nextInt(900000)).toString();
  } 
}