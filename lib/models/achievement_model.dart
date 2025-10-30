class AchievementModel {
  final String id;
  final String title;
  final String description;
  final int targetValue;
  final int currentValue;
  final int rewardGems;
  final bool isUnlocked;
  final DateTime createdAt;
  final DateTime updatedAt;

  AchievementModel({
    required this.id,
    required this.title,
    required this.description,
    required this.targetValue,
    required this.currentValue,
    required this.rewardGems,
    required this.isUnlocked,
    required this.createdAt,
    required this.updatedAt,
  });

  double get progress => (currentValue / targetValue).clamp(0.0, 1.0);

  factory AchievementModel.fromJson(Map<String, dynamic> json) => AchievementModel(
    id: json['id'] as String,
    title: json['title'] as String,
    description: json['description'] as String,
    targetValue: json['targetValue'] as int,
    currentValue: json['currentValue'] as int,
    rewardGems: json['rewardGems'] as int,
    isUnlocked: json['isUnlocked'] as bool,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    'description': description,
    'targetValue': targetValue,
    'currentValue': currentValue,
    'rewardGems': rewardGems,
    'isUnlocked': isUnlocked,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  AchievementModel copyWith({
    String? id,
    String? title,
    String? description,
    int? targetValue,
    int? currentValue,
    int? rewardGems,
    bool? isUnlocked,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => AchievementModel(
    id: id ?? this.id,
    title: title ?? this.title,
    description: description ?? this.description,
    targetValue: targetValue ?? this.targetValue,
    currentValue: currentValue ?? this.currentValue,
    rewardGems: rewardGems ?? this.rewardGems,
    isUnlocked: isUnlocked ?? this.isUnlocked,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
