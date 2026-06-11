import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../controllers/deck_controller.dart';
import '../../controllers/flashcard_controller.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/widgets/empty_state_widget.dart';
import 'widgets/flashcard_view.dart';
import 'widgets/study_controls.dart';
import 'widgets/session_summary_sheet.dart';

class StudyScreen extends StatefulWidget {
  const StudyScreen({super.key, required this.deckId});

  final String deckId;

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FlashcardController>().startStudySession(widget.deckId);
    });
  }

  Future<void> _handleCorrect() async {
    final ctrl = context.read<FlashcardController>();
    await ctrl.markCorrect();
    if (ctrl.isLastCard) return; // don't auto-advance
    ctrl.nextCard();
  }

  Future<void> _handleWrong() async {
    final ctrl = context.read<FlashcardController>();
    await ctrl.markWrong();
    if (ctrl.isLastCard) return;
    ctrl.nextCard();
  }

  void _showSummary() {
    final ctrl = context.read<FlashcardController>();
    final sessionStats = ctrl.getSessionStats(widget.deckId);
    SessionSummarySheet.show(
      context,
      reviewed: sessionStats['reviewed'] as int,
      correct: sessionStats['correct'] as int,
      wrong: sessionStats['wrong'] as int,
      accuracy: sessionStats['accuracy'] as double,
      onStudyAgain: () {
        ctrl.resetStudySession();
      },
      onGoHome: () {
        Navigator.of(context).pop();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Consumer2<DeckController, FlashcardController>(
      builder: (_, deckCtrl, fcCtrl, __) {
        final deck = deckCtrl.getDeckById(widget.deckId);
        final cards = fcCtrl.currentDeckCards;
        final card = fcCtrl.currentCard;
        final index = fcCtrl.currentIndex;
        final total = fcCtrl.cardCount;

        return Scaffold(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded),
              onPressed: () => Navigator.of(context).pop(),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  deck?.title ?? 'Study',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: cs.onSurface,
                  ),
                ),
                if (total > 0)
                  Text(
                    'Card ${index + 1} of $total',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      color: cs.onSurface.withOpacity(0.5),
                    ),
                  ),
              ],
            ),
            actions: [
              if (total > 0)
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: Center(
                    child: Text(
                      '${((index + 1) / total * 100).round()}%',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: cs.primary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          body: cards.isEmpty
              ? EmptyStateWidget(
                  icon: Icons.style_outlined,
                  title: 'No Cards',
                  subtitle:
                      'This deck has no flashcards yet. Add some to start studying!',
                  actionLabel: 'Add Flashcard',
                  onAction: () {
                    Navigator.of(context).pop();
                  },
                )
              : Column(
                  children: [
                    // Progress bar
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSizes.paddingPage),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: total == 0 ? 0 : (index + 1) / total,
                          minHeight: 4,
                          backgroundColor: cs.primary.withOpacity(0.10),
                          valueColor: AlwaysStoppedAnimation<Color>(cs.primary),
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSizes.spacingXXL),

                    // Flashcard
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(
                            horizontal: AppSizes.paddingPage),
                        child: card != null
                            ? FlashcardView(
                                card: card,
                                isAnswerVisible: fcCtrl.isAnswerVisible,
                              )
                            : const SizedBox(),
                      ),
                    ),

                    const SizedBox(height: AppSizes.spacingXL),

                    // Controls
                    if (card != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(
                            AppSizes.paddingPage,
                            0,
                            AppSizes.paddingPage,
                            AppSizes.spacingXXL),
                        child: StudyControls(
                          isAnswerVisible: fcCtrl.isAnswerVisible,
                          isFirstCard: fcCtrl.isFirstCard,
                          isLastCard: fcCtrl.isLastCard,
                          isFavorite: card.isFavorite,
                          onShowAnswer: fcCtrl.showAnswer,
                          onPrevious: fcCtrl.previousCard,
                          onNext: fcCtrl.nextCard,
                          onCorrect: _handleCorrect,
                          onWrong: _handleWrong,
                          onFavorite: () =>
                              fcCtrl.toggleFavorite(card.id),
                          onFinish: _showSummary,
                        ),
                      ),
                  ],
                ),
        );
      },
    );
  }
}
