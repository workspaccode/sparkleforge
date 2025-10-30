class DressItemModel {
  final String id;
  final String name;
  final String category;
  final int price;
  final String currency;
  final bool isOwned;
  final bool isEquipped;
  final DateTime createdAt;
  final DateTime updatedAt;

  DressItemModel({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.currency,
    required this.isOwned,
    required this.isEquipped,
    required this.createdAt,
    required this.updatedAt,
  });

  factory DressItemModel.fromJson(Map<String, dynamic> json) => DressItemModel(
    id: json['id'] as String,
    name: json['name'] as String,
    category: json['category'] as String,
    price: json['price'] as int,
    currency: json['currency'] as String,
    isOwned: json['isOwned'] as bool,
    isEquipped: json['isEquipped'] as bool,
    createdAt: DateTime.parse(json['createdAt'] as String),
    updatedAt: DateTime.parse(json['updatedAt'] as String),
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'category': category,
    'price': price,
    'currency': currency,
    'isOwned': isOwned,
    'isEquipped': isEquipped,
    'createdAt': createdAt.toIso8601String(),
    'updatedAt': updatedAt.toIso8601String(),
  };

  DressItemModel copyWith({
    String? id,
    String? name,
    String? category,
    int? price,
    String? currency,
    bool? isOwned,
    bool? isEquipped,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => DressItemModel(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    price: price ?? this.price,
    currency: currency ?? this.currency,
    isOwned: isOwned ?? this.isOwned,
    isEquipped: isEquipped ?? this.isEquipped,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
}
