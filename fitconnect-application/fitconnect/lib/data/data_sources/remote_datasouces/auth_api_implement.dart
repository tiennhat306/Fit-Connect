import 'package:dio/dio.dart';
import 'package:fitconnect/data/constant/endpoints.dart';
import 'package:fitconnect/data/models/auth/auth_request_model.dart';

class AuthApiImplement {
  final Dio dio;
  AuthApiImplement(this.dio);

  Future<String> verifyRegister(VerifyRegisterRequestModel request) async {
    print('[API] Calling /api/auth/confirm-registration with: ' +
        request.toJson().toString());
    try {
      final response = await dio.post(
        ApiEndpoints.verifyRegister,
        data: request.toJson(),
      );
      print('[API] Response: ' + response.data.toString());
      return response.data['message'];
    } on DioException catch (e) {
      print('[API] DioException: ' +
          (e.response?.data['message'] ?? e.toString()));
      throw Exception(e.response?.data['message']);
    } catch (e) {
      print('[API] Exception: ' + e.toString());
      throw Exception(e.toString());
    }
  }
}
