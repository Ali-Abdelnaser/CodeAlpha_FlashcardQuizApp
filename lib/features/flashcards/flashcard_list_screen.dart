import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../controllers/deck_controller.dart';
import '../../controllers/flashcard_controller.dart';
import '../../models/flashcard_model.dart';
import '../../app/app_routes.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/app_snackbar.dart';
import 'widgets/flashcard_tile.dart';

class FlashcardListScreen extends StatefulWidget {
  const FlashcardListScreen({super.key, required this.deckId});

  final String deckId;

  @override
  State<FlashcardListScreen> createState() => _FlashcardListScreenState();
}

class _FlashcardListScreenState extends State<FlashcardListScreen> {
  String _filter = 'All';
  String _search = '';
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<FlashcardModel> _filtered(List<FlashcardModel> cards) {
    return cards.where((c) {
      // Filter by difficulty/favorites
      final matchFilter = switch (_filter) {
        'Easy' => c.difficulty == 'Easy',
        'Medium' => c.difficulty == 'Medium',
        'Hard' => c.difficulty == 'Hard',
        'Favorites' => c.isFavorite,
        _ => true,
      };
      // Filter by search
      final q = _search.toLowerCase();
      final matchSearch = q.isEmpty ||
          c.question.toLowerCase().contains(q) ||
          c.answer.toLowerCase().contains(q);
      return matchFilter && matchSearch;
    }).toList();
  }

  Future<void> _delete(BuildContext context, FlashcardModel card) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: AppStrings.deleteFlashcard,
      message: AppStrings.deleteFlashcardMessage,
      confirmLabel: AppStrings.delete,
    );
    if (!confirmed || !context.mounted) return;
    await context.read<FlashcardController>().deleteFlashcard(card.id);
    if (context.mounted) {
      AppSnackbar.show(context, AppStrings.flashcardDeleted);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final deckCtrl = context.watch<DeckController>();
    final fcCtrl = context.watch<FlashcardController>();
    final deck = deckCtrl.getDeckById(widget.deckId);
    final allCards = fcCtrl.getCardsByDeck(widget.deckId);
    final filtered = _filtered(allCards);

    const filters = ['All', 'Easy', 'Medium', 'Hard', 'Favorites'];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          deck?.title ?? 'Flashcards',
          style: GoogleFonts.poppins(
              fontSize: 18, fontWeight: FontWeight.w600),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ElevatedButton.icon(
              onPressed: () => Navigator.of(context).pushNamed(
                AppRoutes.addEditFlashcard,
                arguments: <String, dynamic>{
                  'deckId': widget.deckId,
                  'flashcard': null,
                },
              ),
              icon: const Icon(Icons.add_rounded, size: 16),
              label: Text('Add',
                  style: GoogleFonts.poppins(
                      fontSize: 13, fontWeight: FontWeight.w600)),
              style: ElevatedButton.styleFrom(
                minimumSize: Size.zero,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Search
          Padding(
            padding: const EdgeInsets.fromLTRB(
                AppSizes.paddingPage, 8, AppSizes.paddingPage, 8),
            child: TextField(
              controller: _searchCtrl,
              onChanged: (v) => setState(() => _search = v),
              decoration: InputDecoration(
                hintText: AppStrings.searchCards,
                prefixIcon: const Icon(Icons.search_rounded, size: 18),
                suffixIcon: _search.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded, size: 16),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _search = '');
                        },
                      )
                    : null,
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              ),
            ),
          ),

          // Filter chips
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSizes.paddingPage),
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemCount: filters.length,
              itemBuilder: (_, i) {
                final f = filters[i];
                final sel = f == _filter;
                return ChoiceChip(
                  label: Text(f),
                  selected: sel,
                  onSelected: (_) => setState(() => _filter = f),
                  selectedColor: cs.primary.withOpacity(0.15),
                  labelStyle: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: sel ? cs.primary : cs.onSurface.withOpacity(0.6),
                  ),
                  side: BorderSide(
                      color: sel
                          ? cs.primary.withOpacity(0.3)
                          : cs.outline.withOpacity(0.3)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                );
              },
            ),
          ),

          const SizedBox(height: 8),

          // Count
          Padding(
            padding: const EdgeInsets.symmetric(
                horizontal: AppSizes.paddingPage, vertical: 4),
            child: Row(
              children: [
                Text(
                  '${filtered.length} ${filtered.length == 1 ? 'card' : 'cards'}',
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: cs.onSurface.withOpacity(0.45),
                  ),
                ),
              ],
            ),
          ),

          // List
          Expanded(
            child: filtered.isEmpty
                ? EmptyStateWidget(
                    icon: Icons.search_off_rounded,
                    title: 'No cards found',
                    subtitle: _search.isNotEmpty
                        ? 'Try a different search term.'
                        : 'No cards match the selected filter.',
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(
                        top: 4, bottom: AppSizes.spacingHuge),
                    itemCount: filtered.length,
                    itemBuilder: (_, i) {
                      final card = filtered[i];
                      return FlashcardTile(
                        card: card,
                        onEdit: () => Navigator.of(context).pushNamed(
                          AppRoutes.addEditFlashcard,
                          arguments: <String, dynamic>{
                            'deckId': widget.deckId,
                            'flashcard': card,
                          },
                        ),
                        onDelete: () => _delete(context, card),
                        onFavorite: () =>
                            fcCtrl.toggleFavorite(card.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
