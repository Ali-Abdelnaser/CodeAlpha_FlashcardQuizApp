import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/deck_model.dart';
import '../../../models/flashcard_model.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/glass_container.dart';

class DeckCardWidget extends StatelessWidget {
  const DeckCardWidget({
    super.key,
    required this.deck,
    required this.cards,
    required this.onStudy,
    required this.onViewCards,
    required this.onEdit,
    required this.onDelete,
    this.animationDelay = 0,
  });

  final DeckModel deck;
  final List<FlashcardModel> cards;
  final VoidCallback onStudy;
  final VoidCallback onViewCards;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final int animationDelay;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final cardCount = cards.length;
    final reviewed = cards.where((c) => c.hasBeenReviewed).length;
    final progress = cardCount == 0 ? 0.0 : reviewed / cardCount;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingPage),
      child: GlassContainer(
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(18),
        borderRadius: AppSizes.radiusLarge,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Category badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: cs.primary.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    deck.category,
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: cs.primary,
                    ),
                  ),
                ),
                const Spacer(),
                // More menu
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_horiz_rounded,
                      color: cs.onSurface.withOpacity(0.4), size: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  onSelected: (val) {
                    if (val == 'cards') onViewCards();
                    if (val == 'edit') onEdit();
                    if (val == 'delete') onDelete();
                  },
                  itemBuilder: (_) => [
                    PopupMenuItem(
                      value: 'cards',
                      child: Row(
                        children: [
                          Icon(Icons.list_alt_rounded, size: 16, color: cs.primary),
                          const SizedBox(width: 8),
                          Text('View Cards',
                              style: GoogleFonts.poppins(fontSize: 13)),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'edit',
                      child: Row(
                        children: [
                          Icon(Icons.edit_rounded, size: 16, color: cs.secondary),
                          const SizedBox(width: 8),
                          Text('Edit Deck',
                              style: GoogleFonts.poppins(fontSize: 13)),
                        ],
                      ),
                    ),
                    PopupMenuItem(
                      value: 'delete',
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline_rounded,
                              size: 16, color: cs.error),
                          const SizedBox(width: 8),
                          Text('Delete',
                              style: GoogleFonts.poppins(
                                  fontSize: 13, color: cs.error)),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              deck.title,
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: cs.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            if (deck.description.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                deck.description,
                style: GoogleFonts.poppins(
                  fontSize: 13,
                  color: cs.onSurface.withOpacity(0.55),
                  height: 1.4,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 14),
            // Progress bar
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            '$cardCount ${cardCount == 1 ? 'card' : 'cards'}',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: cs.onSurface.withOpacity(0.6),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '${(progress * 100).round()}%',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: cs.primary,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: cs.primary.withOpacity(0.10),
                          valueColor: AlwaysStoppedAnimation<Color>(cs.primary),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                // Study button
                ElevatedButton(
                  onPressed: cardCount > 0 ? onStudy : null,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                    minimumSize: Size.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.play_arrow_rounded, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        AppStrings.study,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      )
          .animate()
          .fadeIn(
            delay: Duration(milliseconds: animationDelay),
            duration: const Duration(milliseconds: 400),
          )
          .slideY(
            begin: 0.15,
            end: 0,
            delay: Duration(milliseconds: animationDelay),
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeOut,
          ),
    );
  }
}
