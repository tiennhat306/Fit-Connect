import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitconnect/domain/models/program.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_bloc.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_event.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_state.dart';
import 'package:fitconnect/presentation/screens/workout/schedule_screen.dart';
import 'package:fitconnect/presentation/screens/workout/workout_plan_form.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';

class RecommendProgramsScreen extends StatefulWidget {
  final List<ProgramData> recommendedPrograms;

  const RecommendProgramsScreen({
    super.key,
    required this.recommendedPrograms,
  });

  @override
  State<RecommendProgramsScreen> createState() =>
      _RecommendProgramsScreenState();
}

class _RecommendProgramsScreenState extends State<RecommendProgramsScreen> {
  final WorkoutApi _workoutApi = WorkoutApi();

  Future<void> _addProgramToMyWorkout(int planId) async {
    try {
      await _workoutApi.addProgramToMyWorkout(planId);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Program added to your workout list!'),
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
        title: const Text('Recommended Programs'),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const WorkoutPlanForm(),
                  ),
                );
              },
              icon: const Icon(Icons.search),
              label: const Text('Search Again'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              ),
            ),
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: widget.recommendedPrograms.length,
        itemBuilder: (context, index) {
          final program = widget.recommendedPrograms[index];
          return ProgramCard(
            program: program,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => BlocProvider.value(
                    value: context.read<WorkoutBloc>(),
                    child: ScheduleScreen(programId: program.planId),
                  ),
                ),
              );
            },
            onAdd: () => _addProgramToMyWorkout(program.planId),
          );
        },
      ),
    );
  }
}

class ProgramCard extends StatelessWidget {
  final ProgramData program;
  final VoidCallback onTap;
  final VoidCallback onAdd;

  const ProgramCard({
    Key? key,
    required this.program,
    required this.onTap,
    required this.onAdd,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(8)),
            child: Image.network(
              program.coverImgUrl,
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  program.planName,
                  style: AppTextStyles.heading3,
                ),
                const SizedBox(height: 8),
                Text(
                  program.planDescription,
                  style: AppTextStyles.body2Regular,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Icon(Icons.fitness_center,
                        size: 16, color: Colors.grey[600]),
                    const SizedBox(width: 4),
                    Text(
                      '${program.duration} ${program.durationUnit}',
                      style: AppTextStyles.body2Regular.copyWith(
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(width: 16),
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
                        program.type,
                        style: AppTextStyles.body2Regular.copyWith(
                          color: AppColors.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    ElevatedButton.icon(
                      onPressed: onAdd,
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text('Add Program'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryColor,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                if (program.ageGroupList.isNotEmpty)
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      Icon(Icons.people, size: 16, color: Colors.grey[600]),
                      const SizedBox(width: 4),
                      ...program.ageGroupList.map((ageGroup) {
                        return Text(
                          ageGroup,
                          style: AppTextStyles.body2Regular.copyWith(
                            color: Colors.grey[600],
                            fontSize: 12,
                          ),
                        );
                      }).toList(),
                    ],
                  ),
                const SizedBox(height: 12),
                // Goals section
                if (program.goalList.isNotEmpty) ...[
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: program.goalList.map((goal) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          goal.goalLabel,
                          style: AppTextStyles.body2Regular.copyWith(
                            color: AppColors.primaryColor,
                            fontSize: 12,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
