class AppStrings {
  AppStrings._();

  static const String appName = 'FlipMind';
  static const String tagline = 'Master concepts one card at a time.';

  // Onboarding
  static const String onboarding1Title = 'Create Flashcards';
  static const String onboarding1Subtitle =
      'Add your own questions and answers for any subject.';
  static const String onboarding2Title = 'Study Smarter';
  static const String onboarding2Subtitle =
      'Flip cards, reveal answers, and review concepts quickly.';
  static const String onboarding3Title = 'Track Progress';
  static const String onboarding3Subtitle =
      'Mark answers as correct or wrong and follow your improvement.';

  // Home
  static const String hello = 'Hello,';
  static const String homeSubtitle = 'What do you want to study today?';
  static const String totalDecks = 'Topics';
  static const String totalCards = 'Cards';
  static const String favorites = 'Favorites';
  static const String reviewed = 'Reviewed';
  static const String noDecksTitle = 'No topics yet';
  static const String noDecksSubtitle =
      'Create your first topic to start studying.';
  static const String createDeck = 'Create Topic';
  static const String newDeck = '+ New Topic';
  static const String study = 'Study';

  // Study
  static const String question = 'Question';
  static const String answer = 'Answer';
  static const String showAnswer = 'Show Answer';
  static const String correct = 'Correct';
  static const String wrong = 'Wrong';
  static const String previous = 'Previous';
  static const String next = 'Next';
  static const String finish = 'Finish';
  static const String studyAgain = 'Study Again';
  static const String backToHome = 'Back to Home';
  static const String sessionComplete = 'Session Complete!';
  static const String cardsReviewed = 'Cards Reviewed';
  static const String correctAnswers = 'Correct';
  static const String wrongAnswers = 'Wrong';
  static const String accuracy = 'Accuracy';

  // Flashcard form
  static const String addFlashcard = 'Add Flashcard';
  static const String editFlashcard = 'Edit Flashcard';
  static const String saveFlashcard = 'Save Flashcard';
  static const String updateFlashcard = 'Update Flashcard';
  static const String selectDeck = 'Select Topic';
  static const String questionHint = 'Enter your question...';
  static const String answerHint = 'Enter the answer...';
  static const String selectCategory = 'Category';
  static const String selectDifficulty = 'Difficulty';
  static const String cancel = 'Cancel';
  static const String flashcardAdded = 'Flashcard added successfully!';
  static const String flashcardUpdated = 'Flashcard updated!';
  static const String flashcardDeleted = 'Flashcard deleted.';

  // Topic form
  static const String addDeckTitle = 'New Topic';
  static const String deckTitle = 'Topic Title';
  static const String deckTitleHint = 'e.g. Flutter Basics';
  static const String deckDescription = 'Description';
  static const String deckDescriptionHint = 'Brief description...';
  static const String deckCategory = 'Category';
  static const String saveDeck = 'Save Topic';
  static const String deckAdded = 'Topic created!';
  static const String deckDeleted = 'Topic deleted.';
  static const String deckUpdated = 'Topic updated!';

  // Delete
  static const String deleteFlashcard = 'Delete Flashcard?';
  static const String deleteFlashcardMessage =
      'This action cannot be undone.';
  static const String deleteDeck = 'Delete Topic?';
  static const String deleteDeckMessage =
      'All flashcards inside this topic will also be deleted. This cannot be undone.';
  static const String delete = 'Delete';

  // Flashcard list
  static const String allCards = 'All';
  static const String searchCards = 'Search cards...';

  // Stats
  static const String stats = 'Progress';
  static const String totalCardsLabel = 'Total Cards';
  static const String reviewedCards = 'Reviewed';
  static const String correctLabel = 'Correct';
  static const String wrongLabel = 'Wrong';
  static const String accuracyLabel = 'Accuracy';
  static const String favoriteCards = 'Favorites';

  // Settings
  static const String settings = 'Settings';
  static const String darkMode = 'Dark Mode';
  static const String darkModeSubtitle = 'Switch between light and dark theme';
  static const String resetSampleData = 'Reset Sample Data';
  static const String resetSampleDataSubtitle =
      'Restore the default sample topics and flashcards';
  static const String clearAllData = 'Clear All Data';
  static const String clearAllDataSubtitle =
      'Permanently delete all topics and flashcards';
  static const String clearAllConfirmTitle = 'Clear All Data?';
  static const String clearAllConfirmMessage =
      'This will permanently delete all your topics and flashcards. This action cannot be undone.';
  static const String clearAll = 'Clear All';
  static const String aboutApp = 'About FlipMind';
  static const String aboutSubtitle =
      'Built with Flutter\nCodeAlpha App Development Internship';
  static const String version = 'Version 1.0.0';

  // Difficulties
  static const String easy = 'Easy';
  static const String medium = 'Medium';
  static const String hard = 'Hard';

  // Categories
  static const List<String> categories = [
    'Flutter',
    'Dart',
    'Programming',
    'English',
    'General',
    'Custom',
  ];

  static const List<String> difficulties = ['Easy', 'Medium', 'Hard'];
}
