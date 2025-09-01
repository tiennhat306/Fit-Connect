import 'package:flutter/material.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';
import 'package:fitconnect/presentation/screens/my_workout/my_schedule_screen.dart';

class MyProgramsScreen extends StatefulWidget {
  const MyProgramsScreen({super.key});

  @override
  State<MyProgramsScreen> createState() => _MyProgramsScreenState();
}

class _MyProgramsScreenState extends State<MyProgramsScreen> {
  final WorkoutApi _workoutApi = WorkoutApi();
  List<MyWorkoutPlanData> _myPrograms = [];
  bool _loading = true;
  bool _hasMoreData = true;
  int _offset = 0;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadMyPrograms();
  }

  Future<void> _loadMyPrograms({bool refresh = false}) async {
    try {
      if (refresh) {
        setState(() {
          _offset = 0;
          _myPrograms.clear();
          _hasMoreData = true;
        });
      }

      setState(() {
        if (refresh) {
          _loading = true;
          _error = null;
        }
      });

      final response = await _workoutApi.getMyWorkoutPlans(
        offset: _offset,
        limit: 10,
      );

      setState(() {
        if (refresh) {
          _myPrograms.clear();
        }
        _myPrograms.addAll(response.data);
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
        title: const Text('My Programs'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _loadMyPrograms(refresh: true),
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
              onPressed: _loadMyPrograms,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (_myPrograms.isEmpty) {
      return const Center(
        child: Text('No programs added yet. Discover and add some programs!'),
      );
    }

    return RefreshIndicator(
      onRefresh: () => _loadMyPrograms(refresh: true),
      child: ListView(
        children: [
          ..._myPrograms.map((program) => MyProgramCard(
                program: program,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MyScheduleScreen(
                        userWorkoutPlanId: program.userWorkoutPlanId,
                        planName: program.planName ?? 'Program',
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
                            onTap: () => _loadMyPrograms(refresh: false),
                            child: Text(
                              'Load More',
                              style: TextStyle(
                                color: AppColors.primaryColor,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          )
                        : Text('No more programs',
                            style: TextStyle(color: Colors.grey)),
              ),
            ),
        ],
      ),
    );
  }
}

class MyProgramCard extends StatelessWidget {
  final MyWorkoutPlanData program;
  final VoidCallback onTap;

  const MyProgramCard({
    Key? key,
    required this.program,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final sessionProgress = (program.totalSessions ?? 0) > 0
        ? ((program.completedSessions ?? 0) /
                (program.totalSessions ?? 1) *
                100)
            .round()
        : 0;
    final exerciseProgress = (program.totalExercises ?? 0) > 0
        ? ((program.completedExercises ?? 0) /
                (program.totalExercises ?? 1) *
                100)
            .round()
        : 0;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  program.coverImgUrl ?? '',
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 200,
                      color: Colors.grey[300],
                      child: const Icon(Icons.error),
                    );
                  },
                ),
                if (program.isActive == true)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: (program.completedSessions ?? 0) >= (program.totalSessions ?? 0) && (program.totalSessions ?? 0) > 0
                            ? Colors.green
                            : Colors.blue,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        (program.completedSessions ?? 0) >= (program.totalSessions ?? 0) && (program.totalSessions ?? 0) > 0
                            ? 'Completed'
                            : 'Active',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    program.planName ?? 'Program',
                    style: AppTextStyles.heading3,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    program.planDescription ?? 'No description available',
                    style: AppTextStyles.body2Regular,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 16),

                  // Type and Age Groups
                  Row(
                    children: [
                      Icon(Icons.category, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          program.type ?? 'Unknown',
                          style: AppTextStyles.body2Regular.copyWith(
                            color: AppColors.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      if ((program.ageGroupList?.isNotEmpty ?? false)) ...[
                        Icon(Icons.people, size: 16, color: Colors.grey[600]),
                        const SizedBox(width: 4),
                        Text(
                          program.ageGroupList!.join(', '),
                          style: AppTextStyles.body2Regular.copyWith(
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Progress Section
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Progress',
                        style: AppTextStyles.body1Semibold,
                      ),
                      const SizedBox(height: 8),

                      // Sessions Progress
                      Row(
                        children: [
                          const Icon(Icons.fitness_center, size: 16),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Sessions: ${program.completedSessions ?? 0}/${program.totalSessions ?? 0}',
                                  style: AppTextStyles.body2Regular,
                                ),
                                const SizedBox(height: 4),
                                LinearProgressIndicator(
                                  value: (program.totalSessions ?? 0) > 0
                                      ? (program.completedSessions ?? 0) /
                                          (program.totalSessions ?? 1)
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
                      const SizedBox(height: 12),

                      // Exercises Progress
                      Row(
                        children: [
                          const Icon(Icons.fitness_center, size: 16),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Exercises: ${program.completedExercises ?? 0}/${program.totalExercises ?? 0}',
                                  style: AppTextStyles.body2Regular,
                                ),
                                const SizedBox(height: 4),
                                LinearProgressIndicator(
                                  value: (program.totalExercises ?? 0) > 0
                                      ? (program.completedExercises ?? 0) /
                                          (program.totalExercises ?? 1)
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
                  ),
                  const SizedBox(height: 16),

                  // Added Date
                  Row(
                    children: [
                      Icon(Icons.calendar_today,
                          size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      Text(
                        'Added: ${_formatDate(program.addedAt ?? DateTime.now())}',
                        style: AppTextStyles.body2Regular.copyWith(
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
