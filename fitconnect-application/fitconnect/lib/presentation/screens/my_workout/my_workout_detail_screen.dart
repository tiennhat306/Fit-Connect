import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitconnect/domain/models/workout_detail.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_bloc.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_event.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_state.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';

class MyWorkoutDetailScreen extends StatefulWidget {
  final int userWorkoutSessionId;
  final String sessionName;

  const MyWorkoutDetailScreen({
    super.key,
    required this.userWorkoutSessionId,
    required this.sessionName,
  });

  @override
  State<MyWorkoutDetailScreen> createState() => _MyWorkoutDetailScreenState();
}

class _MyWorkoutDetailScreenState extends State<MyWorkoutDetailScreen> {
  final WorkoutApi _workoutApi = WorkoutApi();
  List<MyWorkoutExerciseData> _exercises = [];
  bool _loading = true;
  bool _hasMoreData = true;
  int _offset = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadExercises();
  }

  Future<void> _loadExercises({bool refresh = false}) async {
    try {
      if (refresh) {
        setState(() {
          _offset = 0;
          _exercises.clear();
        });
      }

      setState(() {
        if (refresh) {
          _loading = true;
          _error = null;
        }
      });

      final response = await _workoutApi.getMyWorkoutExercises(
        widget.userWorkoutSessionId,
        offset: _offset,
        limit: 10,
      );

      setState(() {
        if (refresh) {
          _exercises = response.data;
        } else {
          _exercises.addAll(response.data);
        }
        _offset += 10;
        _hasMoreData = response.data.isNotEmpty;
        _loading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loading = false;
      });
    }
  }

  Future<void> _markExerciseComplete(int userWorkoutExerciseInstanceId) async {
    try {
      await _workoutApi.markExerciseComplete(userWorkoutExerciseInstanceId);

      // Refresh the exercises list
      await _loadExercises(refresh: true);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Exercise marked as complete!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.sessionName),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _loadExercises(refresh: true),
          ),
        ],
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Error: $_error',
              style: const TextStyle(color: Colors.red),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _loadExercises,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_exercises.isEmpty) {
      return const Center(
        child: Text('No exercises available for this session.'),
      );
    }

    return RefreshIndicator(
      onRefresh: () => _loadExercises(refresh: true),
      child: ListView(
        children: [
          ..._exercises.map((exercise) => MyExerciseCard(
                exercise: exercise,
                onMarkComplete: () => _markExerciseComplete(
                    exercise.userWorkoutExerciseInstanceId),
              )),
          // Load more indicator
          if (_hasMoreData || _loading)
            Container(
              height: 60,
              child: Center(
                child: _loading
                    ? CircularProgressIndicator()
                    : _hasMoreData
                        ? GestureDetector(
                            onTap: () => _loadExercises(refresh: false),
                            child: Text(
                              'Load More',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : Text('No more exercises',
                            style: TextStyle(color: Colors.grey)),
              ),
            ),
        ],
      ),
    );
  }
}

class MyExerciseCard extends StatelessWidget {
  final MyWorkoutExerciseData exercise;
  final VoidCallback onMarkComplete;

  const MyExerciseCard({
    Key? key,
    required this.exercise,
    required this.onMarkComplete,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exercise.exerciseName ?? 'Exercise',
                        style: AppTextStyles.heading3,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      if (exercise.title != null && exercise.title!.isNotEmpty)
                        Text(
                          exercise.title!,
                          style: AppTextStyles.body2Regular.copyWith(
                            color: Colors.grey[600],
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
                if (exercise.isFinished == true)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text(
                      'Completed',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // Exercise Details
            if (exercise.position != null) ...[
              Row(
                children: [
                  Icon(Icons.format_list_numbered,
                      size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Position: ${exercise.position}',
                    style: AppTextStyles.body2Regular.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],

            // Exercise Parameters
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                if (exercise.setsVal != null && exercise.setsVal!.isNotEmpty)
                  _buildParameterChip('Sets: ${exercise.setsVal}'),
                if (exercise.repsVal != null && exercise.repsVal!.isNotEmpty)
                  _buildParameterChip('Reps: ${exercise.repsVal}'),
                if (exercise.secsVal != null && exercise.secsVal!.isNotEmpty)
                  _buildParameterChip('${exercise.secsVal}s'),
                if (exercise.minVal != null && exercise.minVal!.isNotEmpty)
                  _buildParameterChip('${exercise.minVal}min'),
                if (exercise.breathsVal != null &&
                    exercise.breathsVal!.isNotEmpty)
                  _buildParameterChip('${exercise.breathsVal} breaths'),
                if (exercise.miVal != null && exercise.miVal!.isNotEmpty)
                  _buildParameterChip('${exercise.miVal} mi'),
                if (exercise.kmVal != null && exercise.kmVal!.isNotEmpty)
                  _buildParameterChip('${exercise.kmVal} km'),
                if (exercise.lbsVal != null && exercise.lbsVal!.isNotEmpty)
                  _buildParameterChip('${exercise.lbsVal} lbs'),
                if (exercise.kgVal != null && exercise.kgVal!.isNotEmpty)
                  _buildParameterChip('${exercise.kgVal} kg'),
              ],
            ),

            // Rest Duration
            if (exercise.secRest != null || exercise.minRest != null) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.timer, size: 16, color: Colors.orange[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Rest: ${exercise.secRest ?? ''}${exercise.minRest ?? ''}',
                    style: AppTextStyles.body2Regular.copyWith(
                      color: Colors.orange[600],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],

            // Workout Rest Duration
            if (exercise.workoutRestDuration != null &&
                exercise.workoutRestDuration!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.bedtime, size: 16, color: Colors.blue[600]),
                  const SizedBox(width: 4),
                  Text(
                    'Workout Rest: ${exercise.workoutRestDuration}',
                    style: AppTextStyles.body2Regular.copyWith(
                      color: Colors.blue[600],
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],

            // Exercise Images
            if (exercise.imgMale != null || exercise.imgFemale != null) ...[
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.grey[100],
                  child:
                      exercise.imgMale != null && exercise.imgMale!.isNotEmpty
                          ? SvgPicture.network(
                              exercise.imgMale!,
                              fit: BoxFit.contain,
                              placeholderBuilder: (context) => const Center(
                                child: CircularProgressIndicator(),
                              ),
                            )
                          : exercise.imgFemale != null &&
                                  exercise.imgFemale!.isNotEmpty
                              ? SvgPicture.network(
                                  exercise.imgFemale!,
                                  fit: BoxFit.contain,
                                  placeholderBuilder: (context) => const Center(
                                    child: CircularProgressIndicator(),
                                  ),
                                )
                              : const Center(
                                  child: Icon(
                                    Icons.fitness_center,
                                    size: 64,
                                    color: Colors.grey,
                                  ),
                                ),
                ),
              ),
            ],

            // Instructions
            if (exercise.exerciseInstruction != null &&
                exercise.exerciseInstruction!.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(
                'Instructions:',
                style: AppTextStyles.body1Semibold,
              ),
              const SizedBox(height: 4),
              Text(
                exercise.exerciseInstruction!,
                style: AppTextStyles.body2Regular,
              ),
            ],

            // Mark Complete Button
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: exercise.isFinished == true
                  ? ElevatedButton.icon(
                      onPressed: null, // Disabled when completed
                      icon: const Icon(Icons.check_circle),
                      label: const Text('Completed'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        disabledBackgroundColor: Colors.green,
                        disabledForegroundColor: Colors.white,
                      ),
                    )
                  : ElevatedButton.icon(
                      onPressed: onMarkComplete,
                      icon: const Icon(Icons.check),
                      label: const Text('Mark as Complete'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildParameterChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primaryColor.withOpacity(0.3)),
      ),
      child: Text(
        label,
        style: AppTextStyles.body2Regular.copyWith(
          color: AppColors.primaryColor,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
