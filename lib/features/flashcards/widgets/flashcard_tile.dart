import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../models/flashcard_model.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/glass_container.dart';
import 'difficulty_chip.dart';

class FlashcardTile extends StatelessWidget {
  const FlashcardTile({
    super.key,
    required this.card,
    required this.onEdit,
    required this.onDelete,
    required this.onFavorite,
  });

  final FlashcardModel card;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onFavorite;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
          AppSizes.paddingPage, 0, AppSizes.paddingPage, 10),
      child: GlassContainer(
        padding: const EdgeInsets.all(14),
        borderRadius: AppSizes.radiusMedium,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Row(
              children: [
                DifficultyChip(difficulty: card.difficulty, small: true),
                const Spacer(),
                // Favorite
                GestureDetector(
                  onTap: onFavorite,
                  child: Icon(
                    card.isFavorite
                        ? Icons.favorite_rounded
                        : Icons.favorite_border_rounded,
                    size: 18,
                    color: card.isFavorite ? Colors.red : cs.onSurface.withOpacity(0.3),
                  ),
                ),
                const SizedBox(width: 10),
                // Edit
                GestureDetector(
                  onTap: onEdit,
                  child: Icon(Icons.edit_outlined,
                      size: 18, color: cs.primary.withOpacity(0.7)),
                ),
                const SizedBox(width: 10),
                // Delete
                GestureDetector(
                  onTap: onDelete,
                  child: Icon(Icons.delete_outline_rounded,
                      size: 18, color: cs.error.withOpacity(0.7)),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Question
            Text(
              card.question,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: cs.onSurface,
                height: 1.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            // Answer preview
            Text(
              card.answer,
              style: GoogleFonts.poppins(
                fontSize: 12,
                color: cs.onSurface.withOpacity(0.5),
                height: 1.4,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
