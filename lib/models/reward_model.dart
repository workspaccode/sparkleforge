enum RewardType { coins, gems, item }

class RewardModel {
  final String id;
  final RewardType type;
  final int amount;
  final String? itemId;
  final DateTime createdAt;

  RewardModel({
    required this.id,
    required this.type,
    required this.amount,
    this.itemId,
    required this.createdAt,
  });

  factory RewardModel.fromJson(Map<String, dynamic> json) => RewardModel(
    id: json['id'] as String,
    type: RewardType.values.firstWhere((e) => e.name == json['type']),
    amount: json['amount'] as int,
    itemId: json['itemId'] as String?,
    createdAt: DateTime.parse(json['createdAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'type': type.name,
    'amount': amount,
    'itemId': itemId,
    'createdAt': createdAt.toIso8601String(),
  };
}
