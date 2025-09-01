class Schedule {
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
  final int? totalExerciseCount;

  const Schedule({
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
    this.totalExerciseCount,
  });

  factory Schedule.fromJson(Map<String, dynamic> json) {
    return Schedule(
      workoutSessionId: json['workoutSessionId'] as int? ?? 0,
      planId: json['planId'] as int? ?? 0,
      workoutName: json['workoutName'] as String? ?? '',
      goals: json['goals'] as String? ?? '',
      weekNumber: json['weekNumber'] as int? ?? 0,
      dayOfWeek: json['dayOfWeek'] as int? ?? 0,
      isRestDay: json['isRestDay'] as bool? ?? false,
      totalTimeMinutes: json['totalTimeMinutes'] as int? ?? 0,
      totalTimeUnit: json['totalTimeUnit'] as String? ?? '',
      workoutTags: json['workoutTags'] as String? ?? '',
      totalExerciseCount: json['totalExerciseCount'] == null
          ? null
          : (json['totalExerciseCount'] as int?),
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
}
