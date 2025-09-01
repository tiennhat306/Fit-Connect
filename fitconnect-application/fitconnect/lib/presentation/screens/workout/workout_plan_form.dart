import 'package:flutter/material.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';
import 'package:fitconnect/data/models/workout/workout_response_model.dart';
import 'package:fitconnect/presentation/screens/workout/recommend_programs_screen.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database_provider.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/drift_database.dart';

class WorkoutPlanForm extends StatefulWidget {
  const WorkoutPlanForm({Key? key}) : super(key: key);

  @override
  State<WorkoutPlanForm> createState() => _WorkoutPlanFormState();
}

class _WorkoutPlanFormState extends State<WorkoutPlanForm> {
  int? selectedType;
  List<int> selectedGoals = [];
  List<int> selectedEquipment = [];
  int? selectedDifficulty;
  int? selectedAgeGroup;
  bool isSearching = false;
  int? _userId;

  final WorkoutApi _workoutApi = WorkoutApi();
  final AppDatabase _db = dbProvider.database;

  final Map<int, String> typeMap = {1: "Gym", 2: "Home based", 3: "Yoga"};

  final Map<int, String> goalMap = {
    133: "Cardiovascular health",
    103: "Gain muscle",
    102: "Get toned",
    105: "Increase endurance",
    104: "Increase flexibility",
    134: "Improve function",
    101: "Lose fat"
  };

  final Map<int, String> equipMap = {
    28: "Full gym",
    13: "NO EQUIPMENT",
    16: "Dumbbells",
    42: "Kettlebells",
    47: "Medicine Ball",
    64: "Resistance Bands",
    45: "Suspension Straps / TRX",
    41: "Swiss / Exercise Ball"
  };

  final Map<int, String> difficultyMap = {
    98: "Beginner",
    99: "Intermediate",
    100: "Advanced"
  };

  final Map<int, String> ageGroupMap = {
    1: "Teens",
    2: "Adults",
    3: "Older adults"
  };

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    final currentUser = await _db.getCurrentUser();
    setState(() {
      _userId = currentUser?.id;
    });
  }

  Future<void> _handleSearch() async {
    if (_userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please login to search for workout plans'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      isSearching = true;
    });

    try {
      // Convert selected values to proper format
      final workoutTypes = selectedType != null
          ? [selectedType!]
          : [1, 2, 3]; // Default to all types if none selected

      final difficulty = selectedDifficulty != null
          ? selectedDifficulty!
          : 98; // Default to Beginner

      final ageGroups = selectedAgeGroup != null
          ? [ageGroupMap[selectedAgeGroup!]!]
          : ["Adults"]; // Default to Adults

      // Create request model
      final request = RecommendProgramsRequestModel(
        userId: _userId!,
        workoutTypes: workoutTypes,
        goals: selectedGoals.isNotEmpty
            ? selectedGoals
            : [102, 103], // Default goals
        equipment: selectedEquipment.isNotEmpty
            ? selectedEquipment
            : [28, 13], // Default equipment
        difficulty: difficulty,
        ageGroups: ageGroups,
      );

      // Call API
      final response = await _workoutApi.getRecommendPrograms(request);

      // Navigate to recommend programs screen with results
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => RecommendProgramsScreen(
              recommendedPrograms: response.data,
            ),
          ),
        );
      }
    } catch (e) {
      // Show error message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          isSearching = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Workout Plan'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Workout Type', style: AppTextStyles.body1Semibold),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: typeMap.entries.map((entry) {
                return ChoiceChip(
                  label: Text(entry.value),
                  selected: selectedType == entry.key,
                  onSelected: (selected) {
                    setState(() {
                      selectedType = selected ? entry.key : null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Goals', style: AppTextStyles.body1Semibold),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: goalMap.entries.map((entry) {
                return FilterChip(
                  label: Text(entry.value),
                  selected: selectedGoals.contains(entry.key),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        selectedGoals.add(entry.key);
                      } else {
                        selectedGoals.remove(entry.key);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Equipment', style: AppTextStyles.body1Semibold),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: equipMap.entries.map((entry) {
                return FilterChip(
                  label: Text(entry.value),
                  selected: selectedEquipment.contains(entry.key),
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        selectedEquipment.add(entry.key);
                      } else {
                        selectedEquipment.remove(entry.key);
                      }
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Difficulty Level', style: AppTextStyles.body1Semibold),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: difficultyMap.entries.map((entry) {
                return ChoiceChip(
                  label: Text(entry.value),
                  selected: selectedDifficulty == entry.key,
                  onSelected: (selected) {
                    setState(() {
                      selectedDifficulty = selected ? entry.key : null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            Text('Age Group', style: AppTextStyles.body1Semibold),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: ageGroupMap.entries.map((entry) {
                return ChoiceChip(
                  label: Text(entry.value),
                  selected: selectedAgeGroup == entry.key,
                  onSelected: (selected) {
                    setState(() {
                      selectedAgeGroup = selected ? entry.key : null;
                    });
                  },
                );
              }).toList(),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isSearching ? null : _handleSearch,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: isSearching
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(Colors.white),
                            ),
                          ),
                          const SizedBox(width: 12),
                          const Text('Searching...'),
                        ],
                      )
                    : const Text('Search'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
