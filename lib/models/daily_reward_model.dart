class DailyRewardModel {
  final int day;
  final int coins;
  final int gems;
  final bool isClaimed;

  DailyRewardModel({
    required this.day,
    required this.coins,
    required this.gems,
    required this.isClaimed,
  });

  factory DailyRewardModel.fromJson(Map<String, dynamic> json) => DailyRewardModel(
    day: json['day'] as int,
    coins: json['coins'] as int,
    gems: json['gems'] as int,
    isClaimed: json['isClaimed'] as bool,
  );

  Map<String, dynamic> toJson() => {
    'day': day,
    'coins': coins,
    'gems': gems,
    'isClaimed': isClaimed,
  };

  DailyRewardModel copyWith({
    int? day,
    int? coins,
    int? gems,
    bool? isClaimed,
  }) => DailyRewardModel(
    day: day ?? this.day,
    coins: coins ?? this.coins,
    gems: gems ?? this.gems,
    isClaimed: isClaimed ?? this.isClaimed,
  );
}
