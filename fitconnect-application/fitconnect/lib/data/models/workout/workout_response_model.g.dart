// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RecommendProgramsResponseModel _$RecommendProgramsResponseModelFromJson(
        Map<String, dynamic> json) =>
    RecommendProgramsResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => ProgramData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RecommendProgramsResponseModelToJson(
        RecommendProgramsResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination.toJson(),
    };

ProgramData _$ProgramDataFromJson(Map<String, dynamic> json) => ProgramData(
      planId: (json['planId'] as num).toInt(),
      planName: json['name'] as String,
      planDescription: json['description'] as String,
      coverImgUrl: json['coverImgUrl'] as String,
      goalList: (json['goalList'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      equipList: (json['equipList'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      difficulty: (json['difficulty'] as num).toInt(),
      duration: (json['duration'] as num).toInt(),
      durationUnit: json['durationUnit'] as String,
      type: json['type'] as String,
      ageGroupList: (json['ageGroupList'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$ProgramDataToJson(ProgramData instance) =>
    <String, dynamic>{
      'planId': instance.planId,
      'name': instance.planName,
      'description': instance.planDescription,
      'coverImgUrl': instance.coverImgUrl,
      'goalList': instance.goalList,
      'equipList': instance.equipList,
      'difficulty': instance.difficulty,
      'duration': instance.duration,
      'durationUnit': instance.durationUnit,
      'type': instance.type,
      'ageGroupList': instance.ageGroupList,
      'createdAt': instance.createdAt?.toIso8601String(),
    };

MyWorkoutPlansResponseModel _$MyWorkoutPlansResponseModelFromJson(
        Map<String, dynamic> json) =>
    MyWorkoutPlansResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => MyWorkoutPlanData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MyWorkoutPlansResponseModelToJson(
        MyWorkoutPlansResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination.toJson(),
    };

MyWorkoutPlanData _$MyWorkoutPlanDataFromJson(Map<String, dynamic> json) =>
    MyWorkoutPlanData(
      userWorkoutPlanId: (json['userWorkoutPlanId'] as num).toInt(),
      planId: (json['planId'] as num).toInt(),
      planName: json['planName'] as String?,
      planDescription: json['planDescription'] as String?,
      coverImgUrl: json['coverImgUrl'] as String?,
      addedAt: json['addedAt'] == null
          ? null
          : DateTime.parse(json['addedAt'] as String),
      isActive: json['isActive'] as bool?,
      totalSessions: (json['totalSessions'] as num?)?.toInt(),
      completedSessions: (json['completedSessions'] as num?)?.toInt(),
      totalExercises: (json['totalExercises'] as num?)?.toInt(),
      completedExercises: (json['completedExercises'] as num?)?.toInt(),
      type: json['type'] as String?,
      ageGroupList: (json['ageGroupList'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$MyWorkoutPlanDataToJson(MyWorkoutPlanData instance) =>
    <String, dynamic>{
      'userWorkoutPlanId': instance.userWorkoutPlanId,
      'planId': instance.planId,
      'planName': instance.planName,
      'planDescription': instance.planDescription,
      'coverImgUrl': instance.coverImgUrl,
      'addedAt': instance.addedAt?.toIso8601String(),
      'isActive': instance.isActive,
      'totalSessions': instance.totalSessions,
      'completedSessions': instance.completedSessions,
      'totalExercises': instance.totalExercises,
      'completedExercises': instance.completedExercises,
      'type': instance.type,
      'ageGroupList': instance.ageGroupList,
    };

MyWorkoutSessionsResponseModel _$MyWorkoutSessionsResponseModelFromJson(
        Map<String, dynamic> json) =>
    MyWorkoutSessionsResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => MyWorkoutSessionData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MyWorkoutSessionsResponseModelToJson(
        MyWorkoutSessionsResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination.toJson(),
    };

MyWorkoutSessionData _$MyWorkoutSessionDataFromJson(
        Map<String, dynamic> json) =>
    MyWorkoutSessionData(
      userWorkoutSessionId: (json['userWorkoutSessionId'] as num).toInt(),
      workoutSessionId: (json['workoutSessionId'] as num?)?.toInt(),
      workoutName: json['workoutName'] as String?,
      goals: json['goals'] as String?,
      weekNumber: (json['weekNumber'] as num?)?.toInt(),
      dayOfWeek: (json['dayOfWeek'] as num?)?.toInt(),
      isRestDay: json['isRestDay'] as bool?,
      totalTimeMinutes: (json['totalTimeMinutes'] as num?)?.toInt(),
      totalTimeUnit: json['totalTimeUnit'] as String?,
      workoutTags: json['workoutTags'] as String?,
      totalExerciseCount: (json['totalExerciseCount'] as num?)?.toInt(),
      isFinished: json['isFinished'] as bool?,
      startedAt: json['startedAt'] == null
          ? null
          : DateTime.parse(json['startedAt'] as String),
      finishedAt: json['finishedAt'] == null
          ? null
          : DateTime.parse(json['finishedAt'] as String),
      completedExerciseCount: (json['completedExerciseCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$MyWorkoutSessionDataToJson(
        MyWorkoutSessionData instance) =>
    <String, dynamic>{
      'userWorkoutSessionId': instance.userWorkoutSessionId,
      'workoutSessionId': instance.workoutSessionId,
      'workoutName': instance.workoutName,
      'goals': instance.goals,
      'weekNumber': instance.weekNumber,
      'dayOfWeek': instance.dayOfWeek,
      'isRestDay': instance.isRestDay,
      'totalTimeMinutes': instance.totalTimeMinutes,
      'totalTimeUnit': instance.totalTimeUnit,
      'workoutTags': instance.workoutTags,
      'totalExerciseCount': instance.totalExerciseCount,
      'isFinished': instance.isFinished,
      'startedAt': instance.startedAt?.toIso8601String(),
      'finishedAt': instance.finishedAt?.toIso8601String(),
      'completedExerciseCount': instance.completedExerciseCount,
    };

MyWorkoutExercisesResponseModel _$MyWorkoutExercisesResponseModelFromJson(
        Map<String, dynamic> json) =>
    MyWorkoutExercisesResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => MyWorkoutExerciseData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$MyWorkoutExercisesResponseModelToJson(
        MyWorkoutExercisesResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination.toJson(),
    };

MyWorkoutExerciseData _$MyWorkoutExerciseDataFromJson(
        Map<String, dynamic> json) =>
    MyWorkoutExerciseData(
      userWorkoutExerciseInstanceId:
          (json['userWorkoutExerciseInstanceId'] as num).toInt(),
      workoutExerciseInstanceId:
          (json['workoutExerciseInstanceId'] as num?)?.toInt(),
      exerciseId: (json['exerciseId'] as num?)?.toInt(),
      exerciseName: json['exerciseName'] as String?,
      exerciseInstruction: json['exerciseInstruction'] as String?,
      imgMale: json['imgMale'] as String?,
      imgFemale: json['imgFemale'] as String?,
      title: json['title'] as String?,
      position: (json['position'] as num?)?.toInt(),
      setsVal: json['setsVal'] as String?,
      repsVal: json['repsVal'] as String?,
      secsVal: json['secsVal'] as String?,
      minVal: json['minVal'] as String?,
      breathsVal: json['breathsVal'] as String?,
      miVal: json['miVal'] as String?,
      kmVal: json['kmVal'] as String?,
      lbsVal: json['lbsVal'] as String?,
      kgVal: json['kgVal'] as String?,
      secRest: json['secRest'] as String?,
      minRest: json['minRest'] as String?,
      workoutRestDuration: json['workoutRestDuration'] as String?,
      isFinished: json['isFinished'] as bool?,
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
      actualSets: json['actualSets'] as String?,
      actualReps: json['actualReps'] as String?,
      actualDurationSeconds: json['actualDurationSeconds'] as String?,
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$MyWorkoutExerciseDataToJson(
        MyWorkoutExerciseData instance) =>
    <String, dynamic>{
      'userWorkoutExerciseInstanceId': instance.userWorkoutExerciseInstanceId,
      'workoutExerciseInstanceId': instance.workoutExerciseInstanceId,
      'exerciseId': instance.exerciseId,
      'exerciseName': instance.exerciseName,
      'exerciseInstruction': instance.exerciseInstruction,
      'imgMale': instance.imgMale,
      'imgFemale': instance.imgFemale,
      'title': instance.title,
      'position': instance.position,
      'setsVal': instance.setsVal,
      'repsVal': instance.repsVal,
      'secsVal': instance.secsVal,
      'minVal': instance.minVal,
      'breathsVal': instance.breathsVal,
      'miVal': instance.miVal,
      'kmVal': instance.kmVal,
      'lbsVal': instance.lbsVal,
      'kgVal': instance.kgVal,
      'secRest': instance.secRest,
      'minRest': instance.minRest,
      'workoutRestDuration': instance.workoutRestDuration,
      'isFinished': instance.isFinished,
      'completedAt': instance.completedAt?.toIso8601String(),
      'actualSets': instance.actualSets,
      'actualReps': instance.actualReps,
      'actualDurationSeconds': instance.actualDurationSeconds,
      'notes': instance.notes,
    };

Pagination _$PaginationFromJson(Map<String, dynamic> json) => Pagination(
      currentPage: (json['currentPage'] as num).toInt(),
      totalPages: (json['totalPages'] as num).toInt(),
      totalItems: (json['totalItems'] as num).toInt(),
      itemsPerPage: (json['itemsPerPage'] as num).toInt(),
    );

Map<String, dynamic> _$PaginationToJson(Pagination instance) =>
    <String, dynamic>{
      'currentPage': instance.currentPage,
      'totalPages': instance.totalPages,
      'totalItems': instance.totalItems,
      'itemsPerPage': instance.itemsPerPage,
    };

RecommendProgramsRequestModel _$RecommendProgramsRequestModelFromJson(
        Map<String, dynamic> json) =>
    RecommendProgramsRequestModel(
      userId: (json['userId'] as num).toInt(),
      workoutTypes: (json['workoutTypes'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      goals: (json['goals'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      equipment: (json['equipment'] as List<dynamic>)
          .map((e) => (e as num).toInt())
          .toList(),
      difficulty: (json['difficulty'] as num).toInt(),
      ageGroups:
          (json['ageGroups'] as List<dynamic>).map((e) => e as String).toList(),
    );

Map<String, dynamic> _$RecommendProgramsRequestModelToJson(
        RecommendProgramsRequestModel instance) =>
    <String, dynamic>{
      'userId': instance.userId,
      'workoutTypes': instance.workoutTypes,
      'goals': instance.goals,
      'equipment': instance.equipment,
      'difficulty': instance.difficulty,
      'ageGroups': instance.ageGroups,
    };

FriendData _$FriendDataFromJson(Map<String, dynamic> json) => FriendData(
      friendshipId: (json['friendshipId'] as num?)?.toInt(),
      userId: (json['userId'] as num).toInt(),
      userName: json['userName'] as String,
      userEmail: json['userEmail'] as String,
      userAvatarUrl: json['userAvatarUrl'] as String?,
      status: json['status'] as String,
      initiatedAt: json['initiatedAt'] == null
          ? null
          : DateTime.parse(json['initiatedAt'] as String),
      respondedAt: json['respondedAt'] == null
          ? null
          : DateTime.parse(json['respondedAt'] as String),
    );

Map<String, dynamic> _$FriendDataToJson(FriendData instance) =>
    <String, dynamic>{
      'friendshipId': instance.friendshipId,
      'userId': instance.userId,
      'userName': instance.userName,
      'userEmail': instance.userEmail,
      'userAvatarUrl': instance.userAvatarUrl,
      'status': instance.status,
      'initiatedAt': instance.initiatedAt?.toIso8601String(),
      'respondedAt': instance.respondedAt?.toIso8601String(),
    };

FriendsResponseModel _$FriendsResponseModelFromJson(
        Map<String, dynamic> json) =>
    FriendsResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => FriendData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination:
          Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$FriendsResponseModelToJson(
        FriendsResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination.toJson(),
    };

FriendRequestModel _$FriendRequestModelFromJson(Map<String, dynamic> json) =>
    FriendRequestModel(
      toUserId: (json['toUserId'] as num).toInt(),
    );

Map<String, dynamic> _$FriendRequestModelToJson(FriendRequestModel instance) =>
    <String, dynamic>{
      'toUserId': instance.toUserId,
    };

ScheduleResponseModel _$ScheduleResponseModelFromJson(
        Map<String, dynamic> json) =>
    ScheduleResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => ScheduleData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$ScheduleResponseModelToJson(
        ScheduleResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination?.toJson(),
    };

ScheduleData _$ScheduleDataFromJson(Map<String, dynamic> json) => ScheduleData(
      workoutSessionId: (json['workoutSessionId'] as num).toInt(),
      planId: (json['planId'] as num).toInt(),
      workoutName: json['workoutName'] as String?,
      goals: json['goals'] as String?,
      weekNumber: (json['weekNumber'] as num?)?.toInt(),
      dayOfWeek: (json['dayOfWeek'] as num?)?.toInt(),
      isRestDay: json['isRestDay'] as bool,
      totalTimeMinutes: (json['totalTimeMinutes'] as num?)?.toInt(),
      totalTimeUnit: json['totalTimeUnit'] as String?,
      workoutTags: json['workoutTags'] as String?,
      totalExerciseCount: (json['totalExerciseCount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ScheduleDataToJson(ScheduleData instance) =>
    <String, dynamic>{
      'workoutSessionId': instance.workoutSessionId,
      'planId': instance.planId,
      'workoutName': instance.workoutName,
      'goals': instance.goals,
      'weekNumber': instance.weekNumber,
      'dayOfWeek': instance.dayOfWeek,
      'isRestDay': instance.isRestDay,
      'totalTimeMinutes': instance.totalTimeMinutes,
      'totalTimeUnit': instance.totalTimeUnit,
      'workoutTags': instance.workoutTags,
      'totalExerciseCount': instance.totalExerciseCount,
    };

WorkoutDetailResponseModel _$WorkoutDetailResponseModelFromJson(
        Map<String, dynamic> json) =>
    WorkoutDetailResponseModel(
      data: (json['data'] as List<dynamic>)
          .map((e) => WorkoutExerciseData.fromJson(e as Map<String, dynamic>))
          .toList(),
      pagination: json['pagination'] == null
          ? null
          : Pagination.fromJson(json['pagination'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$WorkoutDetailResponseModelToJson(
        WorkoutDetailResponseModel instance) =>
    <String, dynamic>{
      'data': instance.data.map((e) => e.toJson()).toList(),
      'pagination': instance.pagination?.toJson(),
    };

WorkoutExerciseData _$WorkoutExerciseDataFromJson(Map<String, dynamic> json) =>
    WorkoutExerciseData(
      workoutExerciseInstanceId:
          (json['workoutExerciseInstanceId'] as num).toInt(),
      workoutSessionId: (json['workoutSessionId'] as num).toInt(),
      exerciseId: (json['exerciseId'] as num).toInt(),
      exerciseName: json['exerciseName'] as String?,
      exerciseInstruction: json['exerciseInstruction'] as String?,
      imgMale: json['imgMale'] as String?,
      imgFemale: json['imgFemale'] as String?,
      title: json['title'] as String?,
      position: (json['position'] as num?)?.toInt(),
      setsVal: json['setsVal'] as String?,
      repsVal: json['repsVal'] as String?,
      secsVal: json['secsVal'] as String?,
      minVal: json['minVal'] as String?,
      breathsVal: json['breathsVal'] as String?,
      miVal: json['miVal'] as String?,
      kmVal: json['kmVal'] as String?,
      lbsVal: json['lbsVal'] as String?,
      kgVal: json['kgVal'] as String?,
      secRest: json['secRest'] as String?,
      minRest: json['minRest'] as String?,
      workoutRestDuration: json['workoutRestDuration'] as String?,
    );

Map<String, dynamic> _$WorkoutExerciseDataToJson(
        WorkoutExerciseData instance) =>
    <String, dynamic>{
      'workoutExerciseInstanceId': instance.workoutExerciseInstanceId,
      'workoutSessionId': instance.workoutSessionId,
      'exerciseId': instance.exerciseId,
      'exerciseName': instance.exerciseName,
      'exerciseInstruction': instance.exerciseInstruction,
      'imgMale': instance.imgMale,
      'imgFemale': instance.imgFemale,
      'title': instance.title,
      'position': instance.position,
      'setsVal': instance.setsVal,
      'repsVal': instance.repsVal,
      'secsVal': instance.secsVal,
      'minVal': instance.minVal,
      'breathsVal': instance.breathsVal,
      'miVal': instance.miVal,
      'kmVal': instance.kmVal,
      'lbsVal': instance.lbsVal,
      'kgVal': instance.kgVal,
      'secRest': instance.secRest,
      'minRest': instance.minRest,
      'workoutRestDuration': instance.workoutRestDuration,
    };
