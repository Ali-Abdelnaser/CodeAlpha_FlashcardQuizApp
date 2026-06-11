import 'package:flutter/material.dart';
import '../models/deck_model.dart';
import '../models/flashcard_model.dart';
import '../core/services/local_storage_service.dart';

class DeckController extends ChangeNotifier {
  final LocalStorageService _storage;

  DeckController(this._storage);

  List<DeckModel> _decks = [];

  List<DeckModel> get decks => List.unmodifiable(_decks);

  Future<void> init(List<FlashcardModel> flashcards) async {
    if (!_storage.isDataInitialized) {
      await _storage.initSampleData();
    }
    _decks = _storage.loadDecks();
    notifyListeners();
  }

  Future<void> addDeck(DeckModel deck) async {
    _decks.add(deck);
    await _storage.saveDecks(_decks);
    notifyListeners();
  }

  Future<void> updateDeck(DeckModel deck) async {
    final index = _decks.indexWhere((d) => d.id == deck.id);
    if (index == -1) return;
    _decks[index] = deck;
    await _storage.saveDecks(_decks);
    notifyListeners();
  }

  /// Deletes a deck. The caller is responsible for also deleting the deck's
  /// flashcards via FlashcardController.
  Future<void> deleteDeck(String id) async {
    _decks.removeWhere((d) => d.id == id);
    await _storage.saveDecks(_decks);
    notifyListeners();
  }

  DeckModel? getDeckById(String id) {
    try {
      return _decks.firstWhere((d) => d.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> resetSampleData(List<FlashcardModel> currentCards) async {
    await _storage.resetSampleData();
    _decks = _storage.loadDecks();
    notifyListeners();
  }

  Future<void> clearAll() async {
    _decks = [];
    notifyListeners();
  }
}
