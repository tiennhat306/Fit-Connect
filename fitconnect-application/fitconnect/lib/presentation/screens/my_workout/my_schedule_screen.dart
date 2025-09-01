import 'package:flutter/material.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';
import 'package:fitconnect/presentation/screens/my_workout/my_workout_detail_screen.dart';

class MyScheduleScreen extends StatefulWidget {
  final int userWorkoutPlanId;
  final String planName;

  const MyScheduleScreen({
    super.key,
    required this.userWorkoutPlanId,
    required this.planName,
  });

  @override
  State<MyScheduleScreen> createState() => _MyScheduleScreenState();
}

class _MyScheduleScreenState extends State<MyScheduleScreen> {
  final WorkoutApi _workoutApi = WorkoutApi();
  List<MyWorkoutSessionData> _sessions = [];
  bool _loading = true;
  bool _hasMoreData = true;
  int _offset = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadSessions();
  }

  Future<void> _loadSessions({bool refresh = false}) async {
    try {
      if (refresh) {
        setState(() {
          _offset = 0;
          _sessions.clear();
        });
      }

      setState(() {
        if (refresh) {
          _loading = true;
          _error = null;
        }
      });

      final response = await _workoutApi.getMyWorkoutSessions(
        widget.userWorkoutPlanId,
        offset: _offset,
        limit: 10,
      );

      setState(() {
        if (refresh) {
          _sessions = response.data;
        } else {
          _sessions.addAll(response.data);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.planName),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _loadSessions(refresh: true),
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
              onPressed: _loadSessions,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_sessions.isEmpty) {
      return const Center(
        child: Text('No sessions available for this program.'),
      );
    }

    return RefreshIndicator(
      onRefresh: () => _loadSessions(refresh: true),
      child: ListView(
        children: [
          ..._sessions.map((session) => MySessionCard(
                session: session,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyWorkoutDetailScreen(
                        userWorkoutSessionId: session.userWorkoutSessionId,
                        sessionName: session.workoutName ?? 'Session',
                      ),
                    ),
                  );
                },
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
                            onTap: () => _loadSessions(refresh: false),
                            child: Text(
                              'Load More',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : Text('No more sessions',
                            style: TextStyle(color: Colors.grey)),
              ),
            ),
        ],
      ),
    );
  }
}

class MySessionCard extends StatelessWidget {
  final MyWorkoutSessionData session;
  final VoidCallback onTap;

  const MySessionCard({
    Key? key,
    required this.session,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final progress = (session.totalExerciseCount ?? 0) > 0
        ? ((session.completedExerciseCount ?? 0) /
                (session.totalExerciseCount ?? 1) *
                100)
            .round()
        : 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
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
                          session.workoutName ?? 'Session',
                          style: AppTextStyles.heading3,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        if (session.goals != null && session.goals!.isNotEmpty)
                          Text(
                            session.goals!,
                            style: AppTextStyles.body2Regular.copyWith(
                              color: Colors.grey[600],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: session.isFinished == true
                          ? Colors.green
                          : Colors.orange,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      session.isFinished == true ? 'Completed' : 'In Progress',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Session Info
              Row(
                children: [
                  Icon(Icons.access_time, size: 16, color: Colors.grey[600]),
                  const SizedBox(width: 4),
                  Text(
                    '${session.totalTimeMinutes ?? 0} ${session.totalTimeUnit ?? 'min'}',
                    style: AppTextStyles.body2Regular.copyWith(
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(width: 16),
                  if (session.weekNumber != null) ...[
                    Icon(Icons.calendar_view_week,
                        size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      'Week ${session.weekNumber}',
                      style: AppTextStyles.body2Regular.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                  if (session.dayOfWeek != null) ...[
                    Icon(Icons.calendar_today,
                        size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      'Day ${session.dayOfWeek}',
                      style: AppTextStyles.body2Regular.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 12),

              // Progress
              if ((session.totalExerciseCount ?? 0) > 0) ...[
                Row(
                  children: [
                    const Icon(Icons.fitness_center, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Exercises: ${session.completedExerciseCount ?? 0}/${session.totalExerciseCount ?? 0}',
                            style: AppTextStyles.body2Regular,
                          ),
                          const SizedBox(height: 4),
                          LinearProgressIndicator(
                            value: (session.totalExerciseCount ?? 0) > 0
                                ? (session.completedExerciseCount ?? 0) /
                                    (session.totalExerciseCount ?? 1)
                                : 0,
                            backgroundColor: Colors.grey[300],
                            valueColor: AlwaysStoppedAnimation<Color>(
                              AppColors.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],

              // Rest Day Indicator
              if (session.isRestDay == true)
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.orange),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.bedtime, size: 16, color: Colors.orange),
                      const SizedBox(width: 4),
                      Text(
                        'Rest Day',
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
