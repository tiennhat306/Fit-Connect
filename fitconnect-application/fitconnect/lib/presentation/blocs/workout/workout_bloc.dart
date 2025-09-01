import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitconnect/data/repositories/workout_repository.dart';
import 'package:fitconnect/domain/models/workout_detail.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_event.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_state.dart';

// Bloc
class WorkoutBloc extends Bloc<WorkoutEvent, WorkoutState> {
  final WorkoutRepository _repository;

  WorkoutBloc(this._repository) : super(WorkoutInitial()) {
    on<LoadPrograms>(_onLoadPrograms);
    on<LoadSchedule>(_onLoadProgramSchedule);
    on<LoadWorkoutDetail>(_onLoadWorkoutDetails);
  }

  Future<void> _onLoadPrograms(
      LoadPrograms event, Emitter<WorkoutState> emit) async {
    try {
      emit(WorkoutLoading());
      final programs = await _repository.getPrograms();
      emit(ProgramsLoaded(programs));
    } catch (e) {
      emit(WorkoutError(e.toString()));
    }
  }

  Future<void> _onLoadProgramSchedule(
      LoadSchedule event, Emitter<WorkoutState> emit) async {
    try {
      emit(WorkoutLoading());
      final result = await _repository.getProgramSchedule(event.programId);
      emit(ScheduleLoaded(
        program: result.program,
        schedules: result.schedules,
      ));
    } catch (e) {
      emit(WorkoutError(e.toString()));
    }
  }

  Future<void> _onLoadWorkoutDetails(
      LoadWorkoutDetail event, Emitter<WorkoutState> emit) async {
    try {
      emit(WorkoutLoading());
      final sessionId = int.tryParse(event.dataId);
      if (sessionId == null) {
        emit(WorkoutError('Invalid session ID'));
        return;
      }
      final result = await _repository.getWorkoutDetails(sessionId);
      emit(WorkoutDetailsLoaded(
        session: null, // API mới không trả về session info
        details: result.data
            .map((exercise) => WorkoutDetail(
                  workoutExerciseInstanceId: exercise.workoutExerciseInstanceId,
                  workoutSessionId: exercise.workoutSessionId,
                  exerciseId: exercise.exerciseId,
                  exerciseName: exercise.exerciseName ?? '',
                  exerciseInstruction: exercise.exerciseInstruction ?? '',
                  imgMale: exercise.imgMale ?? '',
                  imgFemale: exercise.imgFemale ?? '',
                  title: exercise.title ?? '',
                  position: exercise.position ?? 0,
                  setsVal: exercise.setsVal,
                  repsVal: exercise.repsVal,
                  secsVal: exercise.secsVal,
                  minVal: exercise.minVal,
                  breathsVal: exercise.breathsVal,
                  miVal: exercise.miVal,
                  kmVal: exercise.kmVal,
                  lbsVal: exercise.lbsVal,
                  kgVal: exercise.kgVal,
                  secRest: exercise.secRest,
                  minRest: exercise.minRest,
                  workoutRestDuration: exercise.workoutRestDuration,
                ))
            .toList(),
      ));
    } catch (e) {
      emit(WorkoutError(e.toString()));
    }
  }
}
