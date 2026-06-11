class FlashcardModel {
  final String id;
  final String deckId;
  final String question;
  final String answer;
  final String category;
  final String difficulty;
  final bool isFavorite;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int timesReviewed;
  final int correctCount;
  final int wrongCount;

  const FlashcardModel({
    required this.id,
    required this.deckId,
    required this.question,
    required this.answer,
    required this.category,
    required this.difficulty,
    required this.isFavorite,
    required this.createdAt,
    required this.updatedAt,
    required this.timesReviewed,
    required this.correctCount,
    required this.wrongCount,
  });

  double get accuracy {
    final total = correctCount + wrongCount;
    if (total == 0) return 0.0;
    return correctCount / total;
  }

  bool get hasBeenReviewed => timesReviewed > 0;

  FlashcardModel copyWith({
    String? id,
    String? deckId,
    String? question,
    String? answer,
    String? category,
    String? difficulty,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? timesReviewed,
    int? correctCount,
    int? wrongCount,
  }) {
    return FlashcardModel(
      id: id ?? this.id,
      deckId: deckId ?? this.deckId,
      question: question ?? this.question,
      answer: answer ?? this.answer,
      category: category ?? this.category,
      difficulty: difficulty ?? this.difficulty,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      timesReviewed: timesReviewed ?? this.timesReviewed,
      correctCount: correctCount ?? this.correctCount,
      wrongCount: wrongCount ?? this.wrongCount,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'deckId': deckId,
        'question': question,
        'answer': answer,
        'category': category,
        'difficulty': difficulty,
        'isFavorite': isFavorite,
        'createdAt': createdAt.toIso8601String(),
        'updatedAt': updatedAt.toIso8601String(),
        'timesReviewed': timesReviewed,
        'correctCount': correctCount,
        'wrongCount': wrongCount,
      };

  factory FlashcardModel.fromJson(Map<String, dynamic> json) => FlashcardModel(
        id: json['id'] as String,
        deckId: json['deckId'] as String,
        question: json['question'] as String,
        answer: json['answer'] as String,
        category: json['category'] as String,
        difficulty: json['difficulty'] as String,
        isFavorite: json['isFavorite'] as bool,
        createdAt: DateTime.parse(json['createdAt'] as String),
        updatedAt: DateTime.parse(json['updatedAt'] as String),
        timesReviewed: json['timesReviewed'] as int,
        correctCount: json['correctCount'] as int,
        wrongCount: json['wrongCount'] as int,
      );

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is FlashcardModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
