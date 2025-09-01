class Program {
  final int planId;
  final String coverImgUrl;
  final String name;
  final String description;
  final List<int> goalList;
  final List<int> equipList;
  final int difficulty;
  final int duration;
  final String durationUnit;
  final String type;
  final List<String> ageGroupList;
  final DateTime? createdAt;

  const Program({
    required this.planId,
    required this.coverImgUrl,
    required this.name,
    required this.description,
    required this.goalList,
    required this.equipList,
    required this.difficulty,
    required this.duration,
    required this.durationUnit,
    required this.type,
    required this.ageGroupList,
    this.createdAt,
  });

  // Getters for labels
  List<String> get equipmentLabels =>
      equipList.map((e) => e.toString()).toList();
  String get difficultyLabel {
    if (difficulty >= 95) return 'Advanced';
    if (difficulty >= 80) return 'Intermediate';
    return 'Beginner';
  }

  factory Program.fromJson(Map<String, dynamic> json) {
    DateTime? createdAt;
    if (json['createdAt'] != null && json['createdAt'] is List) {
      final list = List<int>.from(json['createdAt']);
      if (list.length >= 6) {
        createdAt = DateTime(
          list[0],
          list[1],
          list[2],
          list[3],
          list[4],
          list[5],
        );
      }
    }
    return Program(
      planId: json['planId'] as int,
      coverImgUrl: json['coverImgUrl'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      goalList: List<int>.from(json['goalList'] ?? []),
      equipList: List<int>.from(json['equipList'] ?? []),
      difficulty: json['difficulty'] as int,
      duration: json['duration'] as int,
      durationUnit: json['durationUnit'] as String,
      type: json['type'] as String,
      ageGroupList: List<String>.from(json['ageGroupList'] ?? []),
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'planId': planId,
      'coverImgUrl': coverImgUrl,
      'name': name,
      'description': description,
      'goalList': goalList,
      'equipList': equipList,
      'difficulty': difficulty,
      'duration': duration,
      'durationUnit': durationUnit,
      'type': type,
      'ageGroupList': ageGroupList,
      'createdAt': createdAt?.toIso8601String(),
    };
  }
}

const typeMap = {1: "Gym", 2: "Home based", 3: "Yoga"};
const goalMap = {
  133: "Cardiovascular health",
  103: "Gain muscle",
  102: "Get toned",
  105: "Increase endurance",
  104: "Increase flexibility",
  134: "Improve function",
  101: "Lose fat"
};
const equipMap = {
  28: "Full gym",
  13: "NO EQUIPMENT",
  16: "Dumbbells",
  42: "Kettlebells",
  47: "Medicine Ball",
  64: "Resistance Bands",
  45: "Suspension Straps / TRX",
  41: "Swiss / Exercise Ball"
};
const difficultyMap = {98: "Beginner", 99: "Intermediate", 100: "Advanced"};
const ageGroupMap = {1: "Teens", 2: "Adults", 3: "Older adults"};

extension ProgramDisplayExt on Program {
  List<String> get goalLabels =>
      goalList.map((e) => goalMap[e] ?? e.toString()).toList();

  String get difficultyLabel =>
      difficultyMap[difficulty] ?? difficulty.toString();

  String get typeLabel {
    final parsed = int.tryParse(type);
    if (parsed != null) return typeMap[parsed] ?? parsed.toString();
    return type;
  }

  List<String> get ageGroupLabels => ageGroupList.map((e) {
        final parsed = int.tryParse(e);
        if (parsed != null) return ageGroupMap[parsed] ?? parsed.toString();
        return e;
      }).toList();

  String get equipmentLabel {
    if (equipList.isEmpty) return '';
    final non28 = equipList.firstWhere(
        (e) => e != 28 && equipMap.containsKey(e),
        orElse: () => 28);
    return equipMap[non28] ?? non28.toString();
  }
}

// Extension for converting numbers to labels
extension NumberToLabelExt on int {
  String get typeLabel => typeMap[this] ?? toString();
  String get goalLabel => goalMap[this] ?? toString();
  String get equipLabel => equipMap[this] ?? toString();
  String get difficultyLabel => difficultyMap[this] ?? toString();
  String get ageGroupLabel => ageGroupMap[this] ?? toString();
}
