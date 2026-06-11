import 'package:flutter/material.dart';
import '../features/splash/splash_screen.dart';
import '../features/onboarding/onboarding_screen.dart';
import '../features/home/home_screen.dart';
import '../features/study/study_screen.dart';
import '../features/flashcards/add_edit_flashcard_screen.dart';
import '../features/flashcards/flashcard_list_screen.dart';
import '../models/flashcard_model.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String home = '/home';
  static const String study = '/study';
  static const String addEditFlashcard = '/add-edit-flashcard';
  static const String flashcardList = '/flashcard-list';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _slide(const SplashScreen());

      case onboarding:
        return _fade(const OnboardingScreen());

      case home:
        return _fade(const HomeScreen());

      case study:
        final deckId = settings.arguments as String;
        return _slide(StudyScreen(deckId: deckId));

      case addEditFlashcard:
        final args = settings.arguments;
        if (args is Map<String, dynamic>) {
          return _slide(AddEditFlashcardScreen(
            deckId: args['deckId'] as String?,
            flashcard: args['flashcard'] as FlashcardModel?,
          ));
        }
        return _slide(const AddEditFlashcardScreen());

      case flashcardList:
        final deckId = settings.arguments as String;
        return _slide(FlashcardListScreen(deckId: deckId));

      default:
        return _slide(const HomeScreen());
    }
  }

  static PageRoute<T> _fade<T>(Widget page) => PageRouteBuilder<T>(
        pageBuilder: (_, __, ___) => page,
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 250),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(
          opacity: animation,
          child: child,
        ),
      );

  static PageRoute<T> _slide<T>(Widget page) => PageRouteBuilder<T>(
        pageBuilder: (_, __, ___) => page,
        transitionDuration: const Duration(milliseconds: 300),
        reverseTransitionDuration: const Duration(milliseconds: 250),
        transitionsBuilder: (_, animation, __, child) {
          const begin = Offset(1.0, 0.0);
          const end = Offset.zero;
          final tween = Tween(begin: begin, end: end)
              .chain(CurveTween(curve: Curves.easeOutCubic));
          return SlideTransition(
            position: animation.drive(tween),
            child: child,
          );
        },
      );
}
