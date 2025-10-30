class UserModel {
  final String id;
  final String name;
  final int coins;
  final int gems;
  final int currentLevel;
  final int totalScore;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? lastLoginDate;
  final int loginStreak;

  UserModel({
    required this.id,
    required this.name,
    required this.coins,
    required this.gems,
    required this.currentLevel,
    required this.totalScore,
    required this.createdAt,
    required this.updatedAt,
    this.lastLoginDate,
    required this.loginStreak,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'] as String,
    name: json['name'] as String,
    coins: json['coins'] as int,
    gems: json['gems'] as int,
    currentLevel: json['currentLevel'] as int,
    totalScore: json['totalScore'] as int,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
    lastLoginDate: json['lastLoginDate'] != null ? DateTime.parse(json['lastLoginDate'] as String) : null,
    loginStreak: json['loginStreak'] as int,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'coins': coins,
    'gems': gems,
    'currentLevel': currentLevel,
    'totalScore': totalScore,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
    'lastLoginDate': lastLoginDate?.toIso8601String(),
    'loginStreak': loginStreak,
  };

  UserModel copyWith({
    String? id,
    String? name,
    int? coins,
    int? gems,
    int? currentLevel,
    int? totalScore,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastLoginDate,
    int? loginStreak,
  }) => UserModel(
    id: id ?? this.id,
    name: name ?? this.name,
    coins: coins ?? this.coins,
    gems: gems ?? this.gems,
    currentLevel: currentLevel ?? this.currentLevel,
    totalScore: totalScore ?? this.totalScore,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    lastLoginDate: lastLoginDate ?? this.lastLoginDate,
    loginStreak: loginStreak ?? this.loginStreak,
  );
}
