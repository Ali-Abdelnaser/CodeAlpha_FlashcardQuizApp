import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:flashcard_quiz_app/app/flipmind_app.dart';
import 'package:flashcard_quiz_app/controllers/app_controller.dart';
import 'package:flashcard_quiz_app/controllers/deck_controller.dart';
import 'package:flashcard_quiz_app/controllers/flashcard_controller.dart';
import 'package:flashcard_quiz_app/core/services/local_storage_service.dart';

void main() {
  testWidgets('FlipMind app renders', (WidgetTester tester) async {
    final storage = LocalStorageService();
    await storage.init();

    final appController = AppController(storage);
    final deckController = DeckController(storage);
    final flashcardController = FlashcardController(storage);
    await appController.init();
    await flashcardController.init();
    await deckController.init(flashcardController.flashcards);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<AppController>.value(value: appController),
          ChangeNotifierProvider<DeckController>.value(value: deckController),
          ChangeNotifierProvider<FlashcardController>.value(
              value: flashcardController),
        ],
        child: const FlipMindApp(),
      ),
    );

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
