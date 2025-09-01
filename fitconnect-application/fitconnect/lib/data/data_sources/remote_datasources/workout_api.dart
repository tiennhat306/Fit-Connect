import 'package:dio/dio.dart';
import 'package:fitconnect/data/data_sources/dio_network/dio_network.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';

class WorkoutApi {
  // Use the shared Dio instance
  final _dio = DioNetwork.appAPI;

  static const String _plans = '/api/workout-plans';
  static const String _myPlans = '/api/my-workout-plans';

  Future<Map<String, dynamic>> getPrograms() async {
    final response = await _dio.get(_plans);
    return response.data;
  }

  Future<RecommendProgramsResponseModel> getWorkoutPlans(
      {int offset = 0, int limit = 10}) async {
    try {
      final response = await _dio.get(
        _plans,
        queryParameters: {'offset': offset, 'limit': limit},
      );
      return RecommendProgramsResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<ScheduleResponseModel> getProgramSchedule(int planId,
      {int offset = 0, int limit = 10}) async {
    try {
      final response = await _dio.get(
        '$_plans/$planId/sessions',
        queryParameters: {'offset': offset, 'limit': limit},
      );
      return ScheduleResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<WorkoutDetailResponseModel> getWorkoutDetails(int sessionId,
      {int offset = 0, int limit = 10}) async {
    try {
      final response = await _dio.get(
        '$_plans/sessions/$sessionId/exercises',
        queryParameters: {'offset': offset, 'limit': limit},
      );
      return WorkoutDetailResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  // New APIs
  Future<RecommendProgramsResponseModel> getRecommendPrograms(
      RecommendProgramsRequestModel request) async {
    try {
      final response = await _dio.post(
        '$_plans/ai-recommend',
        data: request.toJson(),
        queryParameters: {'offset': 0, 'limit': 10},
      );
      return RecommendProgramsResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> addProgramToMyWorkout(int planId) async {
    try {
      final response = await _dio.post(
        '$_myPlans/add',
        queryParameters: {'planId': planId},
      );
      // Only check if status code is 200, don't try to access response data
      if (response.statusCode != 200) {
        throw Exception('Failed to add program to my workout');
      }
    } catch (e) {
      rethrow;
    }
  }

  Future<MyWorkoutPlansResponseModel> getMyWorkoutPlans(
      {int offset = 0, int limit = 10}) async {
    try {
      final response = await _dio.get(
        _myPlans,
        queryParameters: {'offset': offset, 'limit': limit},
      );
      return MyWorkoutPlansResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<MyWorkoutSessionsResponseModel> getMyWorkoutSessions(
      int userWorkoutPlanId,
      {int offset = 0,
      int limit = 10}) async {
    try {
      final response = await _dio.get(
        '$_myPlans/$userWorkoutPlanId/sessions',
        queryParameters: {'offset': offset, 'limit': limit},
      );
      return MyWorkoutSessionsResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<MyWorkoutExercisesResponseModel> getMyWorkoutExercises(
      int userWorkoutSessionId,
      {int offset = 0,
      int limit = 10}) async {
    try {
      final response = await _dio.get(
        '$_myPlans/sessions/$userWorkoutSessionId/exercises',
        queryParameters: {'offset': offset, 'limit': limit},
      );
      return MyWorkoutExercisesResponseModel.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> markExerciseComplete(int userWorkoutExerciseInstanceId) async {
    try {
      final response = await _dio.post(
        '$_myPlans/exercises/$userWorkoutExerciseInstanceId/complete',
      );
      // Only check if status code is 200, don't try to access response data
      if (response.statusCode != 200) {
        throw Exception('Failed to mark exercise as complete');
      }
    } catch (e) {
      rethrow;
    }
  }
}
