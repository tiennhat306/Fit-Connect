import 'package:json_annotation/json_annotation.dart';

part 'workout_response_model.g.dart';

@JsonSerializable(explicitToJson: true)
class RecommendProgramsResponseModel {
  final List<ProgramData> data;
  final Pagination pagination;

  RecommendProgramsResponseModel({
    required this.data,
    required this.pagination,
  });

  factory RecommendProgramsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$RecommendProgramsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecommendProgramsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ProgramData {
  final int planId;
  @JsonKey(name: 'name')
  final String planName;
  @JsonKey(name: 'description')
  final String planDescription;
  final String coverImgUrl;
  final List<int> goalList;
  final List<int> equipList;
  final int difficulty;
  final int duration;
  final String durationUnit;
  final String type;
  final List<String> ageGroupList;
  final DateTime? createdAt;

  ProgramData({
    required this.planId,
    required this.planName,
    required this.planDescription,
    required this.coverImgUrl,
    required this.goalList,
    required this.equipList,
    required this.difficulty,
    required this.duration,
    required this.durationUnit,
    required this.type,
    required this.ageGroupList,
    this.createdAt,
  });

  factory ProgramData.fromJson(Map<String, dynamic> json) =>
      _$ProgramDataFromJson(json);

  Map<String, dynamic> toJson() => _$ProgramDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MyWorkoutPlansResponseModel {
  final List<MyWorkoutPlanData> data;
  final Pagination pagination;

  MyWorkoutPlansResponseModel({
    required this.data,
    required this.pagination,
  });

  factory MyWorkoutPlansResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MyWorkoutPlansResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyWorkoutPlansResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MyWorkoutPlanData {
  final int userWorkoutPlanId;
  final int planId;
  final String? planName;
  final String? planDescription;
  final String? coverImgUrl;
  final DateTime? addedAt;
  final bool? isActive;
  final int? totalSessions;
  final int? completedSessions;
  final int? totalExercises;
  final int? completedExercises;
  final String? type;
  final List<String>? ageGroupList;

  MyWorkoutPlanData({
    required this.userWorkoutPlanId,
    required this.planId,
    this.planName,
    this.planDescription,
    this.coverImgUrl,
    this.addedAt,
    this.isActive,
    this.totalSessions,
    this.completedSessions,
    this.totalExercises,
    this.completedExercises,
    this.type,
    this.ageGroupList,
  });

  factory MyWorkoutPlanData.fromJson(Map<String, dynamic> json) =>
      _$MyWorkoutPlanDataFromJson(json);

  Map<String, dynamic> toJson() => _$MyWorkoutPlanDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MyWorkoutSessionsResponseModel {
  final List<MyWorkoutSessionData> data;
  final Pagination pagination;

  MyWorkoutSessionsResponseModel({
    required this.data,
    required this.pagination,
  });

  factory MyWorkoutSessionsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MyWorkoutSessionsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$MyWorkoutSessionsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MyWorkoutSessionData {
  final int userWorkoutSessionId;
  final int? workoutSessionId;
  final String? workoutName;
  final String? goals;
  final int? weekNumber;
  final int? dayOfWeek;
  final bool? isRestDay;
  final int? totalTimeMinutes;
  final String? totalTimeUnit;
  final String? workoutTags;
  final int? totalExerciseCount;
  final bool? isFinished;
  final DateTime? startedAt;
  final DateTime? finishedAt;
  final int? completedExerciseCount;

  MyWorkoutSessionData({
    required this.userWorkoutSessionId,
    this.workoutSessionId,
    this.workoutName,
    this.goals,
    this.weekNumber,
    this.dayOfWeek,
    this.isRestDay,
    this.totalTimeMinutes,
    this.totalTimeUnit,
    this.workoutTags,
    this.totalExerciseCount,
    this.isFinished,
    this.startedAt,
    this.finishedAt,
    this.completedExerciseCount,
  });

  factory MyWorkoutSessionData.fromJson(Map<String, dynamic> json) =>
      _$MyWorkoutSessionDataFromJson(json);

  Map<String, dynamic> toJson() => _$MyWorkoutSessionDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MyWorkoutExercisesResponseModel {
  final List<MyWorkoutExerciseData> data;
  final Pagination pagination;

  MyWorkoutExercisesResponseModel({
    required this.data,
    required this.pagination,
  });

  factory MyWorkoutExercisesResponseModel.fromJson(Map<String, dynamic> json) =>
      _$MyWorkoutExercisesResponseModelFromJson(json);

  Map<String, dynamic> toJson() =>
      _$MyWorkoutExercisesResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class MyWorkoutExerciseData {
  final int userWorkoutExerciseInstanceId;
  final int? workoutExerciseInstanceId;
  final int? exerciseId;
  final String? exerciseName;
  final String? exerciseInstruction;
  final String? imgMale;
  final String? imgFemale;
  final String? title;
  final int? position;
  final String? setsVal;
  final String? repsVal;
  final String? secsVal;
  final String? minVal;
  final String? breathsVal;
  final String? miVal;
  final String? kmVal;
  final String? lbsVal;
  final String? kgVal;
  final String? secRest;
  final String? minRest;
  final String? workoutRestDuration;
  final bool? isFinished;
  final DateTime? completedAt;
  final String? actualSets;
  final String? actualReps;
  final String? actualDurationSeconds;
  final String? notes;

  MyWorkoutExerciseData({
    required this.userWorkoutExerciseInstanceId,
    this.workoutExerciseInstanceId,
    this.exerciseId,
    this.exerciseName,
    this.exerciseInstruction,
    this.imgMale,
    this.imgFemale,
    this.title,
    this.position,
    this.setsVal,
    this.repsVal,
    this.secsVal,
    this.minVal,
    this.breathsVal,
    this.miVal,
    this.kmVal,
    this.lbsVal,
    this.kgVal,
    this.secRest,
    this.minRest,
    this.workoutRestDuration,
    this.isFinished,
    this.completedAt,
    this.actualSets,
    this.actualReps,
    this.actualDurationSeconds,
    this.notes,
  });

  factory MyWorkoutExerciseData.fromJson(Map<String, dynamic> json) =>
      _$MyWorkoutExerciseDataFromJson(json);

  Map<String, dynamic> toJson() => _$MyWorkoutExerciseDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class Pagination {
  final int currentPage;
  final int totalPages;
  final int totalItems;
  final int itemsPerPage;

  Pagination({
    required this.currentPage,
    required this.totalPages,
    required this.totalItems,
    required this.itemsPerPage,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) =>
      _$PaginationFromJson(json);

  Map<String, dynamic> toJson() => _$PaginationToJson(this);
}

@JsonSerializable(explicitToJson: true)
class RecommendProgramsRequestModel {
  final int userId;
  final List<int> workoutTypes;
  final List<int> goals;
  final List<int> equipment;
  final int difficulty;
  final List<String> ageGroups;

  RecommendProgramsRequestModel({
    required this.userId,
    required this.workoutTypes,
    required this.goals,
    required this.equipment,
    required this.difficulty,
    required this.ageGroups,
  });

  factory RecommendProgramsRequestModel.fromJson(Map<String, dynamic> json) =>
      _$RecommendProgramsRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$RecommendProgramsRequestModelToJson(this);
}

// New models for friends API
@JsonSerializable(explicitToJson: true)
class FriendData {
  final int? friendshipId;
  final int userId;
  final String userName;
  final String userEmail;
  final String? userAvatarUrl;
  final String status;
  final DateTime? initiatedAt;
  final DateTime? respondedAt;

  FriendData({
    this.friendshipId,
    required this.userId,
    required this.userName,
    required this.userEmail,
    this.userAvatarUrl,
    required this.status,
    this.initiatedAt,
    this.respondedAt,
  });

  factory FriendData.fromJson(Map<String, dynamic> json) =>
      _$FriendDataFromJson(json);

  Map<String, dynamic> toJson() => _$FriendDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class FriendsResponseModel {
  final List<FriendData> data;
  final Pagination pagination;

  FriendsResponseModel({
    required this.data,
    required this.pagination,
  });

  factory FriendsResponseModel.fromJson(Map<String, dynamic> json) =>
      _$FriendsResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$FriendsResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class FriendRequestModel {
  final int toUserId;

  FriendRequestModel({
    required this.toUserId,
  });

  factory FriendRequestModel.fromJson(Map<String, dynamic> json) =>
      _$FriendRequestModelFromJson(json);

  Map<String, dynamic> toJson() => _$FriendRequestModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ScheduleResponseModel {
  final List<ScheduleData> data;
  final Pagination? pagination;

  ScheduleResponseModel({
    required this.data,
    this.pagination,
  });

  factory ScheduleResponseModel.fromJson(Map<String, dynamic> json) =>
      _$ScheduleResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$ScheduleResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class ScheduleData {
  final int workoutSessionId;
  final int planId;
  final String? workoutName;
  final String? goals;
  final int? weekNumber;
  final int? dayOfWeek;
  final bool isRestDay;
  final int? totalTimeMinutes;
  final String? totalTimeUnit;
  final String? workoutTags;
  final int? totalExerciseCount;

  ScheduleData({
    required this.workoutSessionId,
    required this.planId,
    this.workoutName,
    this.goals,
    this.weekNumber,
    this.dayOfWeek,
    required this.isRestDay,
    this.totalTimeMinutes,
    this.totalTimeUnit,
    this.workoutTags,
    this.totalExerciseCount,
  });

  factory ScheduleData.fromJson(Map<String, dynamic> json) =>
      _$ScheduleDataFromJson(json);

  Map<String, dynamic> toJson() => _$ScheduleDataToJson(this);
}

@JsonSerializable(explicitToJson: true)
class WorkoutDetailResponseModel {
  final List<WorkoutExerciseData> data;
  final Pagination? pagination;

  WorkoutDetailResponseModel({
    required this.data,
    this.pagination,
  });

  factory WorkoutDetailResponseModel.fromJson(Map<String, dynamic> json) =>
      _$WorkoutDetailResponseModelFromJson(json);

  Map<String, dynamic> toJson() => _$WorkoutDetailResponseModelToJson(this);
}

@JsonSerializable(explicitToJson: true)
class WorkoutExerciseData {
  final int workoutExerciseInstanceId;
  final int workoutSessionId;
  final int exerciseId;
  final String? exerciseName;
  final String? exerciseInstruction;
  final String? imgMale;
  final String? imgFemale;
  final String? title;
  final int? position;
  final String? setsVal;
  final String? repsVal;
  final String? secsVal;
  final String? minVal;
  final String? breathsVal;
  final String? miVal;
  final String? kmVal;
  final String? lbsVal;
  final String? kgVal;
  final String? secRest;
  final String? minRest;
  final String? workoutRestDuration;

  WorkoutExerciseData({
    required this.workoutExerciseInstanceId,
    required this.workoutSessionId,
    required this.exerciseId,
    this.exerciseName,
    this.exerciseInstruction,
    this.imgMale,
    this.imgFemale,
    this.title,
    this.position,
    this.setsVal,
    this.repsVal,
    this.secsVal,
    this.minVal,
    this.breathsVal,
    this.miVal,
    this.kmVal,
    this.lbsVal,
    this.kgVal,
    this.secRest,
    this.minRest,
    this.workoutRestDuration,
  });

  factory WorkoutExerciseData.fromJson(Map<String, dynamic> json) =>
      _$WorkoutExerciseDataFromJson(json);

  Map<String, dynamic> toJson() => _$WorkoutExerciseDataToJson(this);
}
