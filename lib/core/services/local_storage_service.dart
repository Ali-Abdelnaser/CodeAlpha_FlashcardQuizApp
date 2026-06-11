import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/deck_model.dart';
import '../../models/flashcard_model.dart';
import '../../data/sample_data.dart';

class LocalStorageService {
  static const String _decksKey = 'flipmind_decks';
  static const String _flashcardsKey = 'flipmind_flashcards';
  static const String _themeModeKey = 'flipmind_theme_mode';
  static const String _onboardingSeenKey = 'flipmind_onboarding_seen';
  static const String _dataInitializedKey = 'flipmind_data_initialized';

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  SharedPreferences get _p {
    if (_prefs == null) throw StateError('LocalStorageService not initialized');
    return _prefs!;
  }

  // ─── Decks ───────────────────────────────────────────────────────────────

  Future<void> saveDecks(List<DeckModel> decks) async {
    final jsonList = decks.map((d) => jsonEncode(d.toJson())).toList();
    await _p.setStringList(_decksKey, jsonList);
  }

  List<DeckModel> loadDecks() {
    final jsonList = _p.getStringList(_decksKey) ?? [];
    return jsonList.map((s) => DeckModel.fromJson(jsonDecode(s) as Map<String, dynamic>)).toList();
  }

  // ─── Flashcards ───────────────────────────────────────────────────────────

  Future<void> saveFlashcards(List<FlashcardModel> cards) async {
    final jsonList = cards.map((c) => jsonEncode(c.toJson())).toList();
    await _p.setStringList(_flashcardsKey, jsonList);
  }

  List<FlashcardModel> loadFlashcards() {
    final jsonList = _p.getStringList(_flashcardsKey) ?? [];
    return jsonList
        .map((s) => FlashcardModel.fromJson(jsonDecode(s) as Map<String, dynamic>))
        .toList();
  }

  // ─── Theme ────────────────────────────────────────────────────────────────

  Future<void> saveThemeMode(ThemeMode mode) async {
    await _p.setString(_themeModeKey, mode.name);
  }

  ThemeMode loadThemeMode() {
    final value = _p.getString(_themeModeKey);
    return switch (value) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
  }

  // ─── Onboarding ───────────────────────────────────────────────────────────

  Future<void> saveOnboardingSeen(bool seen) async {
    await _p.setBool(_onboardingSeenKey, seen);
  }

  bool loadOnboardingSeen() {
    return _p.getBool(_onboardingSeenKey) ?? false;
  }

  // ─── Sample data init ─────────────────────────────────────────────────────

  bool get isDataInitialized => _p.getBool(_dataInitializedKey) ?? false;

  Future<void> initSampleData() async {
    await saveDecks(SampleData.sampleDecks);
    await saveFlashcards(SampleData.sampleFlashcards);
    await _p.setBool(_dataInitializedKey, true);
  }

  Future<void> resetSampleData() async {
    // Keep existing user data but re-seed sample decks & cards
    final existingDecks = loadDecks();
    final existingCards = loadFlashcards();

    // Remove old sample decks
    final sampleDeckIds = SampleData.sampleDecks.map((d) => d.id).toSet();
    final userDecks = existingDecks.where((d) => !sampleDeckIds.contains(d.id)).toList();
    final userCards = existingCards.where((c) => !sampleDeckIds.contains(c.deckId)).toList();

    final mergedDecks = [...SampleData.sampleDecks, ...userDecks];
    final mergedCards = [...SampleData.sampleFlashcards, ...userCards];

    await saveDecks(mergedDecks);
    await saveFlashcards(mergedCards);
    await _p.setBool(_dataInitializedKey, true);
  }

  Future<void> clearAllData() async {
    await _p.remove(_decksKey);
    await _p.remove(_flashcardsKey);
    await _p.remove(_dataInitializedKey);
  }
}
