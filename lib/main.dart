import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'app/flipmind_app.dart';
import 'controllers/app_controller.dart';
import 'controllers/deck_controller.dart';
import 'controllers/flashcard_controller.dart';
import 'core/services/local_storage_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Init storage
  final storage = LocalStorageService();
  await storage.init();

  // Init controllers
  final appController = AppController(storage);
  final deckController = DeckController(storage);
  final flashcardController = FlashcardController(storage);

  await appController.init();
  await flashcardController.init();
  await deckController.init(flashcardController.flashcards);

  runApp(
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
}
