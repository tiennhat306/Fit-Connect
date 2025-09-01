import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';
import 'package:fitconnect/domain/models/program.dart';
import 'package:fitconnect/domain/models/schedule.dart';
import 'package:fitconnect/domain/models/workout_detail.dart';

class ProgramWithSchedules {
  final Program program;
  final List<Schedule> schedules;
  ProgramWithSchedules({required this.program, required this.schedules});
}

class WorkoutRepository {
  final WorkoutApi _api;

  WorkoutRepository(this._api);

  Future<List<Program>> getPrograms() async {
    final response = await _api.getPrograms();
    final List<dynamic> data = response['data'] as List<dynamic>? ?? [];
    return data.map((json) => Program.fromJson(json)).toList();
  }

  Future<ProgramWithSchedules> getProgramSchedule(int planId) async {
    final response = await _api.getProgramSchedule(planId);

    // Since API doesn't return program info, we'll create a placeholder
    // You might want to fetch program details separately if needed
    final program = Program(
      planId: planId,
      coverImgUrl: '', // Placeholder
      name: 'Program $planId', // Placeholder
      description: '', // Placeholder
      goalList: [], // Placeholder
      equipList: [], // Placeholder
      difficulty: 0, // Placeholder
      duration: 0, // Placeholder
      durationUnit: '', // Placeholder
      type: '', // Placeholder
      ageGroupList: [], // Placeholder
      createdAt: null, // Placeholder
    );

    // Convert ScheduleData to Schedule
    final schedules = response.data
        .map((scheduleData) => Schedule(
              workoutSessionId: scheduleData.workoutSessionId,
              planId: scheduleData.planId,
              workoutName: scheduleData.workoutName ?? '',
              goals: scheduleData.goals ?? '',
              weekNumber: scheduleData.weekNumber ?? 0,
              dayOfWeek: scheduleData.dayOfWeek ?? 0,
              isRestDay: scheduleData.isRestDay,
              totalTimeMinutes: scheduleData.totalTimeMinutes ?? 0,
              totalTimeUnit: scheduleData.totalTimeUnit ?? '',
              workoutTags: scheduleData.workoutTags ?? '',
              totalExerciseCount: scheduleData.totalExerciseCount,
            ))
        .toList();

    return ProgramWithSchedules(program: program, schedules: schedules);
  }

  Future<WorkoutDetailResponseModel> getWorkoutDetails(int sessionId,
      {int offset = 0, int limit = 10}) async {
    return await _api.getWorkoutDetails(sessionId,
        offset: offset, limit: limit);
  }

  // New methods for paginated APIs
  Future<RecommendProgramsResponseModel> getWorkoutPlans({
    int offset = 0,
    int limit = 10,
  }) async {
    return await _api.getWorkoutPlans(offset: offset, limit: limit);
  }

  Future<ScheduleResponseModel> getProgramSchedulePaginated(
    int planId, {
    int offset = 0,
    int limit = 10,
  }) async {
    return await _api.getProgramSchedule(planId, offset: offset, limit: limit);
  }

  Future<RecommendProgramsResponseModel> getRecommendPrograms(
    RecommendProgramsRequestModel request,
  ) async {
    return await _api.getRecommendPrograms(request);
  }

  Future<void> addProgramToMyWorkout(int planId) async {
    await _api.addProgramToMyWorkout(planId);
  }

  Future<MyWorkoutPlansResponseModel> getMyWorkoutPlans({
    int offset = 0,
    int limit = 10,
  }) async {
    return await _api.getMyWorkoutPlans(offset: offset, limit: limit);
  }

  Future<MyWorkoutSessionsResponseModel> getMyWorkoutSessions(
    int userWorkoutPlanId, {
    int offset = 0,
    int limit = 10,
  }) async {
    return await _api.getMyWorkoutSessions(
      userWorkoutPlanId,
      offset: offset,
      limit: limit,
    );
  }

  Future<MyWorkoutExercisesResponseModel> getMyWorkoutExercises(
    int userWorkoutSessionId, {
    int offset = 0,
    int limit = 10,
  }) async {
    return await _api.getMyWorkoutExercises(
      userWorkoutSessionId,
      offset: offset,
      limit: limit,
    );
  }

  Future<void> markExerciseComplete(int userWorkoutExerciseInstanceId) async {
    await _api.markExerciseComplete(userWorkoutExerciseInstanceId);
  }
}
