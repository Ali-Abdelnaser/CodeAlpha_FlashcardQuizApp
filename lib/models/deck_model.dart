
class DeckModel {
  final String id;
  final String title;
  final String description;
  final String category;
  final DateTime createdAt;

  const DeckModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.createdAt,
  });

  DeckModel copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    DateTime? createdAt,
  }) {
    return DeckModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'category': category,
        'createdAt': createdAt.toIso8601String(),
      };

  factory DeckModel.fromJson(Map<String, dynamic> json) => DeckModel(
        id: json['id'] as String,
        title: json['title'] as String,
        description: json['description'] as String,
        category: json['category'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DeckModel && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
