import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/flashcard_model.dart';
import '../core/services/local_storage_service.dart';

class FlashcardController extends ChangeNotifier {
  final LocalStorageService _storage;
  static const _uuid = Uuid();

  FlashcardController(this._storage);

  List<FlashcardModel> _flashcards = [];
  String? _selectedDeckId;
  int _currentIndex = 0;
  bool _isAnswerVisible = false;

  // ─── Getters ──────────────────────────────────────────────────────────────

  List<FlashcardModel> get flashcards => List.unmodifiable(_flashcards);

  String? get selectedDeckId => _selectedDeckId;

  int get currentIndex => _currentIndex;

  bool get isAnswerVisible => _isAnswerVisible;

  List<FlashcardModel> getCardsByDeck(String deckId) =>
      _flashcards.where((c) => c.deckId == deckId).toList();

  List<FlashcardModel> getFavoriteCards() =>
      _flashcards.where((c) => c.isFavorite).toList();

  FlashcardModel? get currentCard {
    final cards = _selectedDeckId != null
        ? getCardsByDeck(_selectedDeckId!)
        : [];
    if (cards.isEmpty || _currentIndex >= cards.length) return null;
    return cards[_currentIndex];
  }

  List<FlashcardModel> get currentDeckCards =>
      _selectedDeckId != null ? getCardsByDeck(_selectedDeckId!) : [];

  bool get isFirstCard => _currentIndex == 0;

  bool get isLastCard {
    final cards = currentDeckCards;
    return cards.isEmpty || _currentIndex >= cards.length - 1;
  }

  int get cardCount => currentDeckCards.length;

  // ─── Init ─────────────────────────────────────────────────────────────────

  Future<void> init() async {
    _flashcards = _storage.loadFlashcards();
    notifyListeners();
  }

  // ─── CRUD ─────────────────────────────────────────────────────────────────

  Future<void> addFlashcard(FlashcardModel card) async {
    _flashcards.add(card);
    await _storage.saveFlashcards(_flashcards);
    notifyListeners();
  }

  Future<void> updateFlashcard(FlashcardModel card) async {
    final index = _flashcards.indexWhere((c) => c.id == card.id);
    if (index == -1) return;
    _flashcards[index] = card;
    await _storage.saveFlashcards(_flashcards);
    notifyListeners();
  }

  Future<void> deleteFlashcard(String id) async {
    _flashcards.removeWhere((c) => c.id == id);
    await _storage.saveFlashcards(_flashcards);
    notifyListeners();
  }

  Future<void> deleteCardsByDeck(String deckId) async {
    _flashcards.removeWhere((c) => c.deckId == deckId);
    await _storage.saveFlashcards(_flashcards);
    notifyListeners();
  }

  Future<void> toggleFavorite(String id) async {
    final index = _flashcards.indexWhere((c) => c.id == id);
    if (index == -1) return;
    _flashcards[index] = _flashcards[index].copyWith(
      isFavorite: !_flashcards[index].isFavorite,
    );
    await _storage.saveFlashcards(_flashcards);
    notifyListeners();
  }

  // ─── Study session ────────────────────────────────────────────────────────

  void startStudySession(String deckId) {
    _selectedDeckId = deckId;
    _currentIndex = 0;
    _isAnswerVisible = false;
    notifyListeners();
  }

  void showAnswer() {
    _isAnswerVisible = true;
    notifyListeners();
  }

  void hideAnswer() {
    _isAnswerVisible = false;
    notifyListeners();
  }

  void nextCard() {
    if (!isLastCard) {
      _currentIndex++;
      _isAnswerVisible = false;
      notifyListeners();
    }
  }

  void previousCard() {
    if (!isFirstCard) {
      _currentIndex--;
      _isAnswerVisible = false;
      notifyListeners();
    }
  }

  void resetStudySession() {
    _currentIndex = 0;
    _isAnswerVisible = false;
    notifyListeners();
  }

  Future<void> markCorrect() async {
    final card = currentCard;
    if (card == null) return;
    final updated = card.copyWith(
      timesReviewed: card.timesReviewed + 1,
      correctCount: card.correctCount + 1,
      updatedAt: DateTime.now(),
    );
    await updateFlashcard(updated);
  }

  Future<void> markWrong() async {
    final card = currentCard;
    if (card == null) return;
    final updated = card.copyWith(
      timesReviewed: card.timesReviewed + 1,
      wrongCount: card.wrongCount + 1,
      updatedAt: DateTime.now(),
    );
    await updateFlashcard(updated);
  }

  // ─── Stats ────────────────────────────────────────────────────────────────

  Map<String, dynamic> getStats() {
    final total = _flashcards.length;
    final reviewed = _flashcards.where((c) => c.hasBeenReviewed).length;
    final totalCorrect = _flashcards.fold<int>(0, (sum, c) => sum + c.correctCount);
    final totalWrong = _flashcards.fold<int>(0, (sum, c) => sum + c.wrongCount);
    final favorites = _flashcards.where((c) => c.isFavorite).length;
    final totalAnswered = totalCorrect + totalWrong;
    final accuracy = totalAnswered == 0 ? 0.0 : totalCorrect / totalAnswered;

    final easy = _flashcards.where((c) => c.difficulty == 'Easy').length;
    final medium = _flashcards.where((c) => c.difficulty == 'Medium').length;
    final hard = _flashcards.where((c) => c.difficulty == 'Hard').length;

    return {
      'total': total,
      'reviewed': reviewed,
      'correct': totalCorrect,
      'wrong': totalWrong,
      'accuracy': accuracy,
      'favorites': favorites,
      'easy': easy,
      'medium': medium,
      'hard': hard,
    };
  }

  Map<String, dynamic> getSessionStats(String deckId) {
    final cards = getCardsByDeck(deckId);
    final reviewed = cards.where((c) => c.hasBeenReviewed).length;
    final correct = cards.fold<int>(0, (sum, c) => sum + c.correctCount);
    final wrong = cards.fold<int>(0, (sum, c) => sum + c.wrongCount);
    final total = correct + wrong;
    final accuracy = total == 0 ? 0.0 : correct / total;
    return {
      'reviewed': reviewed,
      'correct': correct,
      'wrong': wrong,
      'accuracy': accuracy,
    };
  }

  // ─── Persistence reset ────────────────────────────────────────────────────

  Future<void> loadAfterReset() async {
    _flashcards = _storage.loadFlashcards();
    notifyListeners();
  }

  Future<void> clearAll() async {
    _flashcards = [];
    _selectedDeckId = null;
    _currentIndex = 0;
    _isAnswerVisible = false;
    notifyListeners();
  }

  static String newId() => _uuid.v4();
}
