import 'package:fitconnect/domain/models/program.dart';
import 'package:fitconnect/domain/models/schedule.dart';

class ScheduleWithProgram {
  final Program program;
  final List<Schedule> schedules;

  const ScheduleWithProgram({
    required this.program,
    required this.schedules,
  });

  factory ScheduleWithProgram.fromJson(Map<String, dynamic> json) {
    try {
      print('Parsing ScheduleWithProgram from: $json'); // Debug log

      final program = Program.fromJson(json['program'] as Map<String, dynamic>);
      final schedules = (json['schedules'] as List)
          .map(
              (schedule) => Schedule.fromJson(schedule as Map<String, dynamic>))
          .toList();

      return ScheduleWithProgram(
        program: program,
        schedules: schedules,
      );
    } catch (e) {
      print('Error parsing ScheduleWithProgram: $e'); // Debug log
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'program': program.toJson(),
      'schedules': schedules.map((schedule) => schedule.toJson()).toList(),
    };
  }
}
