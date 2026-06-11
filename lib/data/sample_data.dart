import 'package:uuid/uuid.dart';
import '../models/deck_model.dart';
import '../models/flashcard_model.dart';

class SampleData {
  static const _uuid = Uuid();

  static List<DeckModel> get sampleDecks {
    return [
      DeckModel(
        id: 'deck_flutter_basics',
        title: 'Flutter Basics',
        description: 'Core Flutter concepts for beginners.',
        category: 'Flutter',
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
      ),
      DeckModel(
        id: 'deck_programming_basics',
        title: 'Programming Basics',
        description: 'Fundamental programming concepts.',
        category: 'Programming',
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ];
  }

  static List<FlashcardModel> get sampleFlashcards {
    final now = DateTime.now();
    return [
      // Flutter Basics
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_flutter_basics',
        question: 'What is Flutter?',
        answer:
            'Flutter is an open-source UI toolkit by Google for building natively compiled apps from a single codebase.',
        category: 'Flutter',
        difficulty: 'Easy',
        isFavorite: false,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),
      
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_flutter_basics',
        question: 'What is a Widget in Flutter?',
        answer:
            'A widget is the basic building block of a Flutter user interface. Everything in Flutter is a widget.',
        category: 'Flutter',
        difficulty: 'Easy',
        isFavorite: false,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_flutter_basics',
        question: 'What is StatefulWidget?',
        answer:
            'A StatefulWidget is a widget that can change its state during runtime. It rebuilds when setState() is called.',
        category: 'Flutter',
        difficulty: 'Medium',
        isFavorite: true,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_flutter_basics',
        question: 'What is StatelessWidget?',
        answer:
            'A StatelessWidget is a widget that does not change after it is built. It has no mutable state.',
        category: 'Flutter',
        difficulty: 'Easy',
        isFavorite: false,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_flutter_basics',
        question: 'What is hot reload in Flutter?',
        answer:
            'Hot reload updates the UI quickly without restarting the whole app, preserving the current app state.',
        category: 'Flutter',
        difficulty: 'Easy',
        isFavorite: false,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),

      // Programming Basics
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_programming_basics',
        question: 'What is a variable?',
        answer:
            'A variable stores data that can be used and changed in a program.',
        category: 'Programming',
        difficulty: 'Easy',
        isFavorite: false,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_programming_basics',
        question: 'What is a function?',
        answer:
            'A function is a reusable block of code that performs a specific task.',
        category: 'Programming',
        difficulty: 'Easy',
        isFavorite: false,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_programming_basics',
        question: 'What is an API?',
        answer:
            'An API (Application Programming Interface) allows different software systems to communicate with each other.',
        category: 'Programming',
        difficulty: 'Medium',
        isFavorite: true,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_programming_basics',
        question: 'What is version control?',
        answer:
            'Version control tracks code changes over time and helps developers collaborate without overwriting each other\'s work.',
        category: 'Programming',
        difficulty: 'Medium',
        isFavorite: false,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),
      FlashcardModel(
        id: _uuid.v4(),
        deckId: 'deck_programming_basics',
        question: 'What is debugging?',
        answer:
            'Debugging is the process of finding and fixing errors (bugs) in code.',
        category: 'Programming',
        difficulty: 'Easy',
        isFavorite: false,
        createdAt: now,
        updatedAt: now,
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      ),
    ];
  }
}
