import 'package:equatable/equatable.dart';

abstract class WorkoutEvent extends Equatable {
  const WorkoutEvent();

  @override
  List<Object> get props => [];
}

class LoadPrograms extends WorkoutEvent {
  const LoadPrograms();

  @override
  List<Object> get props => [];
}

class LoadSchedule extends WorkoutEvent {
  final int programId;

  const LoadSchedule(this.programId);

  @override
  List<Object> get props => [programId];
}

class LoadWorkoutDetail extends WorkoutEvent {
  final String dataId;

  const LoadWorkoutDetail(this.dataId);

  @override
  List<Object> get props => [dataId];
}
