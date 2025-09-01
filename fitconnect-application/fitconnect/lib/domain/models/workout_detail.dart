class WorkoutSession {
  final int workoutSessionId;
  final int planId;
  final String workoutName;
  final String goals;
  final int weekNumber;
  final int dayOfWeek;
  final bool isRestDay;
  final int totalTimeMinutes;
  final String totalTimeUnit;
  final String workoutTags;
  final int totalExerciseCount;

  WorkoutSession({
    required this.workoutSessionId,
    required this.planId,
    required this.workoutName,
    required this.goals,
    required this.weekNumber,
    required this.dayOfWeek,
    required this.isRestDay,
    required this.totalTimeMinutes,
    required this.totalTimeUnit,
    required this.workoutTags,
    required this.totalExerciseCount,
  });

  factory WorkoutSession.fromJson(Map<String, dynamic> json) {
    return WorkoutSession(
      workoutSessionId: json['workoutSessionId'] as int,
      planId: json['planId'] as int,
      workoutName: json['workoutName'] as String,
      goals: json['goals'] as String,
      weekNumber: json['weekNumber'] as int,
      dayOfWeek: json['dayOfWeek'] as int,
      isRestDay: json['isRestDay'] as bool,
      totalTimeMinutes: json['totalTimeMinutes'] as int,
      totalTimeUnit: json['totalTimeUnit'] as String,
      workoutTags: json['workoutTags'] as String,
      totalExerciseCount: json['totalExerciseCount'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'workoutSessionId': workoutSessionId,
      'planId': planId,
      'workoutName': workoutName,
      'goals': goals,
      'weekNumber': weekNumber,
      'dayOfWeek': dayOfWeek,
      'isRestDay': isRestDay,
      'totalTimeMinutes': totalTimeMinutes,
      'totalTimeUnit': totalTimeUnit,
      'workoutTags': workoutTags,
      'totalExerciseCount': totalExerciseCount,
    };
  }

  List<String> get goalList {
    return goals.split(', ').map((goal) => goal.trim()).toList();
  }

  List<String> get tagList {
    return workoutTags.split(', ').map((tag) => tag.trim()).toList();
  }
}

class WorkoutDetail {
  final int workoutExerciseInstanceId;
  final int workoutSessionId;
  final int exerciseId;
  final String exerciseName;
  final String exerciseInstruction;
  final String imgMale;
  final String imgFemale;
  final String title;
  final int position;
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

  WorkoutDetail({
    required this.workoutExerciseInstanceId,
    required this.workoutSessionId,
    required this.exerciseId,
    required this.exerciseName,
    required this.exerciseInstruction,
    required this.imgMale,
    required this.imgFemale,
    required this.title,
    required this.position,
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

  factory WorkoutDetail.fromJson(Map<String, dynamic> json) {
    return WorkoutDetail(
      workoutExerciseInstanceId: json['workoutExerciseInstanceId'] as int,
      workoutSessionId: json['workoutSessionId'] as int,
      exerciseId: json['exerciseId'] as int,
      exerciseName: json['exerciseName'] as String,
      exerciseInstruction: json['exerciseInstruction'] as String,
      imgMale: json['imgMale'] as String,
      imgFemale: json['imgFemale'] as String,
      title: json['title'] as String,
      position: json['position'] as int,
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
  }

  Map<String, dynamic> toJson() {
    return {
      'workoutExerciseInstanceId': workoutExerciseInstanceId,
      'workoutSessionId': workoutSessionId,
      'exerciseId': exerciseId,
      'exerciseName': exerciseName,
      'exerciseInstruction': exerciseInstruction,
      'imgMale': imgMale,
      'imgFemale': imgFemale,
      'title': title,
      'position': position,
      'setsVal': setsVal,
      'repsVal': repsVal,
      'secsVal': secsVal,
      'minVal': minVal,
      'breathsVal': breathsVal,
      'miVal': miVal,
      'kmVal': kmVal,
      'lbsVal': lbsVal,
      'kgVal': kgVal,
      'secRest': secRest,
      'minRest': minRest,
      'workoutRestDuration': workoutRestDuration,
    };
  }

  String get metaInfo {
    final List<String> parts = [];

    // Always add sets first if it's not empty
    if (setsVal?.isNotEmpty == true) {
      parts.add('$setsVal sets');
    }

    // Add other non-empty values
    if (secsVal?.isNotEmpty == true) parts.add('$secsVal secs');
    if (repsVal?.isNotEmpty == true) parts.add('$repsVal reps');
    if (minVal?.isNotEmpty == true) parts.add('$minVal min');
    if (breathsVal?.isNotEmpty == true) parts.add('$breathsVal breaths');
    if (miVal?.isNotEmpty == true) parts.add('$miVal mi');
    if (kmVal?.isNotEmpty == true) parts.add('$kmVal km');
    if (lbsVal?.isNotEmpty == true) parts.add('$lbsVal lbs');
    if (kgVal?.isNotEmpty == true) parts.add('$kgVal kg');

    // Add rest time at the end if it exists
    if (secRest?.isNotEmpty == true) {
      parts.add('$secRest sec rest');
    } else if (minRest?.isNotEmpty == true) {
      parts.add('$minRest min rest');
    }

    return parts.join('|');
  }
}

class WorkoutResponse {
  final WorkoutSession session;
  final List<WorkoutDetail> exercises;

  WorkoutResponse({
    required this.session,
    required this.exercises,
  });

  factory WorkoutResponse.fromJson(Map<String, dynamic> json) {
    return WorkoutResponse(
      session: WorkoutSession.fromJson(json['session']),
      exercises: (json['exercises'] as List)
          .map((exercise) => WorkoutDetail.fromJson(exercise))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'session': session.toJson(),
      'exercises': exercises.map((exercise) => exercise.toJson()).toList(),
    };
  }
}
