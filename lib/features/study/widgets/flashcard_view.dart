import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/flashcard_model.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/glass_container.dart';

class FlashcardView extends StatelessWidget {
  const FlashcardView({
    super.key,
    required this.card,
    required this.isAnswerVisible,
  });

  final FlashcardModel card;
  final bool isAnswerVisible;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 400),
      switchInCurve: Curves.easeOut,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) {
        return FadeTransition(
          opacity: animation,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.95, end: 1.0).animate(animation),
            child: child,
          ),
        );
      },
      child: isAnswerVisible
          ? _CardFace(
              key: const ValueKey('answer'),
              label: 'Answer',
              labelColor: AppColors.lightSuccess,
              labelIcon: Icons.check_circle_rounded,
              content: card.answer,
              difficulty: card.difficulty,
              isAnswer: true,
            )
          : _CardFace(
              key: const ValueKey('question'),
              label: 'Question',
              labelColor: cs.primary,
              labelIcon: Icons.help_outline_rounded,
              content: card.question,
              difficulty: null,
              isAnswer: false,
            ),
    );
  }
}

class _CardFace extends StatelessWidget {
  const _CardFace({
    super.key,
    required this.label,
    required this.labelColor,
    required this.labelIcon,
    required this.content,
    required this.isAnswer,
    this.difficulty,
  });

  final String label;
  final Color labelColor;
  final IconData labelIcon;
  final String content;
  final bool isAnswer;
  final String? difficulty;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return GlassContainer(
      padding: const EdgeInsets.all(24),
      borderRadius: AppSizes.radiusXL,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: AppSizes.flashcardMinHeight),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Label
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(labelIcon, size: 14, color: labelColor.withOpacity(0.8)),
                const SizedBox(width: 6),
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                    color: labelColor.withOpacity(0.8),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Content
            Text(
              content,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: isAnswer ? 20 : 22,
                fontWeight: isAnswer ? FontWeight.w500 : FontWeight.w600,
                color: cs.onSurface,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 24),

            // Difficulty chip (answer side)
            if (difficulty != null) ...[
              _DifficultyBadge(difficulty: difficulty!),
            ] else ...[
              Text(
                'Tap "Show Answer" to reveal',
                style: GoogleFonts.poppins(
                  fontSize: 12,
                  color: cs.onSurface.withOpacity(0.35),
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _DifficultyBadge extends StatelessWidget {
  const _DifficultyBadge({required this.difficulty});

  final String difficulty;

  Color _color() {
    return switch (difficulty) {
      'Easy' => AppColors.easyColor,
      'Hard' => AppColors.hardColor,
      _ => AppColors.mediumColor,
    };
  }

  @override
  Widget build(BuildContext context) {
    final color = _color();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.25), width: 1),
      ),
      child: Text(
        difficulty,
        style: GoogleFonts.poppins(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
