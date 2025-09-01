import 'package:flutter/material.dart';
import 'package:fitconnect/domain/models/program.dart';
import 'package:fitconnect/domain/models/schedule.dart';
import 'package:fitconnect/presentation/screens/workout/workout_detail_screen.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';

class ScheduleScreen extends StatefulWidget {
  final int programId;

  const ScheduleScreen({
    super.key,
    required this.programId,
  });

  @override
  State<ScheduleScreen> createState() => _ScheduleScreenState();
}

class _ScheduleScreenState extends State<ScheduleScreen> {
  final WorkoutApi _workoutApi = WorkoutApi();
  final List<ScheduleData> _schedules = [];
  bool _loading = false;
  bool _hasMoreData = true;
  int _offset = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSchedule(refresh: true);
  }

  Future<void> _loadSchedule({bool refresh = false}) async {
    try {
      if (refresh) {
        setState(() {
          _offset = 0;
          _schedules.clear();
          _hasMoreData = true;
        });
      }

      setState(() {
        if (refresh) {
          _loading = true;
          _error = null;
        }
      });

      final response = await _workoutApi.getProgramSchedule(
        widget.programId,
        offset: _offset,
        limit: 10,
      );

      setState(() {
        if (refresh) {
          _schedules.clear();
        }
        _schedules.addAll(response.data);
        _offset += 10; // Tăng offset 10 mỗi lần
        _hasMoreData = response.data.isNotEmpty; // Có data thì còn load được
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
        title: Text('Schedule'),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_loading && _schedules.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (_error != null && _schedules.isEmpty) {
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
              onPressed: () => _loadSchedule(refresh: true),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_schedules.isEmpty) {
      return const Center(
        child: Text('No schedules available for this program.'),
      );
    }

    return RefreshIndicator(
      onRefresh: () => _loadSchedule(refresh: true),
      child: ListView(
        children: [
          ..._schedules.map((schedule) => ScheduleCard(schedule: schedule)),
          // Load more indicator
          if (_hasMoreData || _loading)
            Container(
              height: 60,
              child: Center(
                child: _loading
                    ? CircularProgressIndicator()
                    : _hasMoreData
                        ? GestureDetector(
                            onTap: () => _loadSchedule(refresh: false),
                            child: Text(
                              'Load More',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : Text('No more schedules',
                            style: TextStyle(color: Colors.grey)),
              ),
            ),
        ],
      ),
    );
  }
}

class ScheduleCard extends StatelessWidget {
  final ScheduleData schedule;

  const ScheduleCard({
    super.key,
    required this.schedule,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      child: InkWell(
        onTap: () {
          if (!schedule.isRestDay) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    WorkoutDetailScreen(sessionId: schedule.workoutSessionId),
              ),
            );
          }
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Week and Day with blue border
              if (schedule.weekNumber != null && schedule.dayOfWeek != null)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.primaryColor, width: 1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Week ${schedule.weekNumber}, Day ${schedule.dayOfWeek}',
                    style: AppTextStyles.body2Semibold.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),

              const SizedBox(height: 12),

              // Workout name (bold)
              if (schedule.workoutName != null)
                Text(
                  schedule.workoutName!,
                  style: AppTextStyles.heading2.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

              const SizedBox(height: 8),

              // Time and tags
              Row(
                children: [
                  Icon(Icons.timer, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    schedule.isRestDay
                        ? 'REST'
                        : '${schedule.totalTimeMinutes ?? 0} ${schedule.totalTimeUnit ?? 'min'}',
                    style: AppTextStyles.body2Regular.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  if (schedule.totalExerciseCount != null) ...[
                    const SizedBox(width: 16),
                    Icon(Icons.fitness_center,
                        size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      '${schedule.totalExerciseCount} exercises',
                      style: AppTextStyles.body2Regular.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 8),

              // Goals (rounded with gray text)
              if (schedule.goals != null && schedule.goals!.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: schedule.goals!.split(', ').map((goal) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[300]!),
                      ),
                      child: Text(
                        goal.trim(),
                        style: AppTextStyles.body2Regular.copyWith(
                          color: Colors.grey[600],
                          fontSize: 12,
                        ),
                      ),
                    );
                  }).toList(),
                ),

              const SizedBox(height: 8),

              // Workout tags
              if (schedule.workoutTags != null &&
                  schedule.workoutTags!.isNotEmpty)
                Text(
                  schedule.workoutTags!,
                  style: AppTextStyles.body2Regular.copyWith(
                    color: Colors.grey[500],
                    fontStyle: FontStyle.italic,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
