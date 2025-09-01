import 'package:flutter/material.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WorkoutDetailScreen extends StatefulWidget {
  final int sessionId;

  const WorkoutDetailScreen({Key? key, required this.sessionId})
      : super(key: key);

  @override
  State<WorkoutDetailScreen> createState() => _WorkoutDetailScreenState();
}

class _WorkoutDetailScreenState extends State<WorkoutDetailScreen> {
  final WorkoutApi _workoutApi = WorkoutApi();
  List<WorkoutExerciseData> _exercises = [];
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
          _hasMoreData = true;
        });
      }

      setState(() {
        if (refresh) {
          _loading = true;
          _error = null;
        }
      });

      final response = await _workoutApi.getWorkoutDetails(
        widget.sessionId,
        offset: _offset,
        limit: 10,
      );

      setState(() {
        if (refresh) {
          _exercises.clear();
        }
        _exercises.addAll(response.data);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Workout Details'),
        backgroundColor: Colors.transparent,
        elevation: 0,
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
    if (_loading && _exercises.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _exercises.isEmpty) {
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
              onPressed: () => _loadExercises(refresh: true),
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
          ..._exercises.map((exercise) => Column(
                children: [
                  ExerciseCard(exercise: exercise),
                  // Add rest period if exists
                  if (exercise.workoutRestDuration != null &&
                      exercise.workoutRestDuration!.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 14,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primaryColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.timer_outlined,
                                  color: AppColors.primaryColor,
                                  size: 20,
                                ),
                                const SizedBox(width: 12),
                                Text(
                                  exercise.workoutRestDuration!,
                                  style: AppTextStyles.body1Semibold.copyWith(
                                    color: AppColors.primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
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

class ExerciseCard extends StatefulWidget {
  final WorkoutExerciseData exercise;

  const ExerciseCard({Key? key, required this.exercise}) : super(key: key);

  @override
  State<ExerciseCard> createState() => _ExerciseCardState();
}

class _ExerciseCardState extends State<ExerciseCard> {
  bool isCompleted = false;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 24),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Exercise Image
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(12)),
                child: Container(
                  width: double.infinity,
                  height: 200,
                  color: Colors.grey[100],
                  child: widget.exercise.imgMale != null
                      ? SvgPicture.network(
                          widget.exercise.imgMale!,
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
              // Exercise Content
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    20, 20, 20, 80), // Increased bottom padding for button
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.exercise.exerciseName ?? 'Exercise',
                      style: AppTextStyles.heading2,
                    ),
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 12,
                      runSpacing: 8,
                      children: _buildMetaInfoWidgets(),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      widget.exercise.exerciseInstruction ??
                          'No instructions available',
                      style: AppTextStyles.body1,
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Completion Status
          Positioned(
            bottom: 20,
            right: 20,
            child: _buildScheduleCompletionStatus(),
          ),
        ],
      ),
    );
  }

  Widget _buildScheduleCompletionStatus() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: isCompleted
            ? Colors.green.withOpacity(0.1)
            : Colors.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCompleted ? Colors.green : Colors.grey,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isCompleted ? Icons.check_circle : Icons.schedule,
            color: isCompleted ? Colors.green : Colors.grey,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            isCompleted ? 'Completed' : 'Scheduled',
            style: AppTextStyles.body2.copyWith(
              color: isCompleted ? Colors.green : Colors.grey,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildMetaInfoWidgets() {
    final List<Widget> widgets = [];

    if (widget.exercise.setsVal != null &&
        widget.exercise.setsVal!.isNotEmpty) {
      widgets.add(_buildMetaItem('sets', widget.exercise.setsVal!));
    }
    if (widget.exercise.secsVal != null &&
        widget.exercise.secsVal!.isNotEmpty) {
      widgets.add(_buildMetaItem('secs', widget.exercise.secsVal!));
    }
    if (widget.exercise.repsVal != null &&
        widget.exercise.repsVal!.isNotEmpty) {
      widgets.add(_buildMetaItem('reps', widget.exercise.repsVal!));
    }
    if (widget.exercise.minVal != null && widget.exercise.minVal!.isNotEmpty) {
      widgets.add(_buildMetaItem('min', widget.exercise.minVal!));
    }
    if (widget.exercise.breathsVal != null &&
        widget.exercise.breathsVal!.isNotEmpty) {
      widgets.add(_buildMetaItem('breaths', widget.exercise.breathsVal!));
    }
    if (widget.exercise.miVal != null && widget.exercise.miVal!.isNotEmpty) {
      widgets.add(_buildMetaItem('mi', widget.exercise.miVal!));
    }
    if (widget.exercise.kmVal != null && widget.exercise.kmVal!.isNotEmpty) {
      widgets.add(_buildMetaItem('km', widget.exercise.kmVal!));
    }
    if (widget.exercise.lbsVal != null && widget.exercise.lbsVal!.isNotEmpty) {
      widgets.add(_buildMetaItem('lbs', widget.exercise.lbsVal!));
    }
    if (widget.exercise.kgVal != null && widget.exercise.kgVal!.isNotEmpty) {
      widgets.add(_buildMetaItem('kg', widget.exercise.kgVal!));
    }
    if (widget.exercise.secRest != null &&
        widget.exercise.secRest!.isNotEmpty) {
      widgets.add(_buildMetaItem('rest', '${widget.exercise.secRest!}s'));
    } else if (widget.exercise.minRest != null &&
        widget.exercise.minRest!.isNotEmpty) {
      widgets.add(_buildMetaItem('rest', '${widget.exercise.minRest!}m'));
    }

    return widgets;
  }

  Widget _buildMetaItem(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$label: ',
            style: AppTextStyles.body2.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
          Text(
            value,
            style: AppTextStyles.body2Semibold.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}
