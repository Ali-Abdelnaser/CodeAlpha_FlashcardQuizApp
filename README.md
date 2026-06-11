# FlipMind - Flashcard Quiz App

<div align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter" alt="Flutter"/>
  <img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart" alt="Dart"/>
  <img src="https://img.shields.io/badge/Material_3-Design-purple?style=for-the-badge" alt="Material 3"/>
  <img src="https://img.shields.io/badge/CodeAlpha-Internship-orange?style=for-the-badge" alt="CodeAlpha"/>
</div>

---

**FlipMind** is a modern, premium flashcard quiz app built with Flutter for the **CodeAlpha App Development Internship**.

> *Master concepts one card at a time.*

---

## ✨ Features

- **📚 Decks** — Organize flashcards into topic-based decks
- **🃏 Flashcard Study Mode** — Flip through cards one at a time
- **👁 Show Answer** — Reveal the answer with a smooth animation
- **⬅️ ➡️ Navigation** — Previous and Next card controls
- **✅ Correct / ❌ Wrong** — Mark your answers to track progress
- **➕ Add Flashcard** — Create new cards with question, answer, category and difficulty
- **✏️ Edit Flashcard** — Update existing cards
- **🗑️ Delete Flashcard** — Remove cards with confirmation dialog
- **❤️ Favorites** — Mark cards as favorite for quick review
- **📊 Progress Stats** — Accuracy, reviewed count, difficulty breakdown
- **🌙 Dark Mode** — Seamless light/dark theme toggle
- **💾 Local Storage** — Data persists after app restarts (SharedPreferences)
- **🎨 Glass UI** — Glassmorphism cards using BackdropFilter
- **✨ Animations** — Smooth entry, flip, and feedback animations
- **🚀 Onboarding** — 3-page first-run onboarding experience

---

## 📦 Packages Used

| Package | Purpose |
|---|---|
| `native_liquid_glass_flutter` | Glass surfaces (iOS native + Flutter fallback) |
| `shared_preferences` | Local data persistence |
| `google_fonts` | Poppins typography |
| `provider` | State management |
| `uuid` | Unique ID generation |
| `flutter_animate` | Smooth micro-animations |

---

## 🚀 How to Run

```bash
# Clone the repository
git clone https://github.com/Ali-Abdelnaser/CodeAlpha_FlashcardQuizApp.git

# Navigate to the project
cd CodeAlpha_FlashcardQuizApp

# Install dependencies
flutter pub get

# Run the app
flutter run
```

---

## 🗂️ Project Structure

```
lib/
  main.dart                         # App entry point
  app/
    flipmind_app.dart               # Root MaterialApp
    app_theme.dart                  # Light/dark themes
    app_routes.dart                 # Named route definitions
  core/
    constants/
      app_colors.dart               # Color palette
      app_strings.dart              # String constants
      app_sizes.dart                # Spacing/size tokens
    services/
      local_storage_service.dart    # SharedPreferences wrapper
    widgets/
      glass_container.dart          # Custom glassmorphism widget
      primary_button.dart           # Reusable CTA button
      empty_state_widget.dart       # Empty state UI
      confirm_dialog.dart           # Delete confirmation dialog
      app_snackbar.dart             # Themed feedback snackbar
  models/
    deck_model.dart                 # Deck data model
    flashcard_model.dart            # Flashcard data model
  data/
    sample_data.dart                # Default decks and cards
  controllers/
    app_controller.dart             # Theme + onboarding state
    deck_controller.dart            # Deck CRUD
    flashcard_controller.dart       # Flashcard CRUD + study session
  features/
    splash/splash_screen.dart
    onboarding/onboarding_screen.dart
    home/home_screen.dart
    study/study_screen.dart
    flashcards/
      add_edit_flashcard_screen.dart
      flashcard_list_screen.dart
    stats/stats_screen.dart
    settings/settings_screen.dart
```

---

## 🎨 Design System

- **Font**: Poppins (Google Fonts)
- **Primary**: `#5B5FEF` / Dark: `#8B5CF6`
- **Background**: `#F7F7FB` / Dark: `#0F172A`
- **Corner Radius**: 16–32px
- **Glass**: BackdropFilter with blur + gradient overlay

---

## 📱 Screens

1. **Splash** — Branded intro with fade+scale animation
2. **Onboarding** — 3-page first-run tutorial
3. **Home** — Decks list with stats summary
4. **Study** — Flashcard study mode with answer reveal
5. **Add/Edit Flashcard** — Form with validation
6. **Flashcard List** — All cards with search and filter
7. **Stats** — Accuracy and progress overview
8. **Settings** — Theme, data management, about

---

## 🏢 About

Built for the **CodeAlpha App Development Internship** — Task 2: Flashcard Quiz App.

Developer: **Ali Abdelnaser**
