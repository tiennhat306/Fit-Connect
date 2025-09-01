import 'package:equatable/equatable.dart';
import 'package:fitconnect/domain/models/program.dart';
import 'package:fitconnect/domain/models/schedule.dart';
import 'package:fitconnect/domain/models/workout_detail.dart';

abstract class WorkoutState extends Equatable {
  const WorkoutState();

  @override
  List<Object?> get props => [];
}

class WorkoutInitial extends WorkoutState {}

class WorkoutLoading extends WorkoutState {}

class ProgramsLoaded extends WorkoutState {
  final List<Program> programs;

  const ProgramsLoaded(this.programs);

  @override
  List<Object> get props => [programs];
}

class ScheduleLoaded extends WorkoutState {
  final Program program;
  final List<Schedule> schedules;

  const ScheduleLoaded({
    required this.program,
    required this.schedules,
  });

  @override
  List<Object?> get props => [program, schedules];
}

class WorkoutDetailsLoaded extends WorkoutState {
  final WorkoutSession? session;
  final List<WorkoutDetail> details;

  const WorkoutDetailsLoaded({
    this.session,
    required this.details,
  });

  @override
  List<Object?> get props => [session, details];
}

class WorkoutError extends WorkoutState {
  final String message;

  const WorkoutError(this.message);

  @override
  List<Object> get props => [message];
}
