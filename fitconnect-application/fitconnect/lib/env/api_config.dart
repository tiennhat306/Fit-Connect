class ApiConfig {
  static const String baseUrl =
      'http://192.168.10.152:8080/api'; // Thay thế bằng domain của bạn

  // Workout endpoints
  static String get programs => '$baseUrl/programs';
  static String programSchedule(int programId) =>
      '$baseUrl/programs/$programId/schedule';
  static String workoutDetails(String dataId) =>
      '$baseUrl/workouts/$dataId/details';
}
