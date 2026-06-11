import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../controllers/deck_controller.dart';
import '../../controllers/flashcard_controller.dart';
import '../../models/deck_model.dart';
import '../../app/app_routes.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../core/widgets/empty_state_widget.dart';
import '../../core/widgets/app_snackbar.dart';
import '../stats/stats_screen.dart';
import '../settings/settings_screen.dart';
import 'widgets/home_header.dart';
import 'widgets/stats_summary_row.dart';
import 'widgets/deck_card_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentTab,
        children: const [
          _DeckListPage(),
          StatsScreen(),
          SettingsScreen(),
        ],
      ),
      bottomNavigationBar: _BottomNav(
        currentIndex: _currentTab,
        onTap: (i) => setState(() => _currentTab = i),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.currentIndex, required this.onTap});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final items = [
      _NavItem(Icons.home_rounded, Icons.home_outlined, 'Home'),
      _NavItem(Icons.insights_rounded, Icons.insights_outlined, 'Progress'),
      _NavItem(Icons.settings_rounded, Icons.settings_outlined, 'Settings'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
        border: Border(
          top: BorderSide(color: cs.outline.withOpacity(0.15), width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(items.length, (i) {
              final selected = i == currentIndex;
              final item = items[i];
              return Expanded(
                child: InkWell(
                  onTap: () => onTap(i),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 4),
                        decoration: BoxDecoration(
                          color: selected
                              ? cs.primary.withOpacity(0.12)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          selected ? item.activeIcon : item.icon,
                          color: selected
                              ? cs.primary
                              : cs.onSurface.withOpacity(0.4),
                          size: 22,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        item.label,
                        style: GoogleFonts.poppins(
                          fontSize: 10,
                          fontWeight:
                              selected ? FontWeight.w600 : FontWeight.w400,
                          color: selected
                              ? cs.primary
                              : cs.onSurface.withOpacity(0.4),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData activeIcon;
  final IconData icon;
  final String label;

  const _NavItem(this.activeIcon, this.icon, this.label);
}

// ─── Deck list page ───────────────────────────────────────────────────────────

class _DeckListPage extends StatelessWidget {
  const _DeckListPage();

  void _showAddDeckSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _AddDeckSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final deckController = context.watch<DeckController>();
    final fcController = context.watch<FlashcardController>();
    final decks = deckController.decks;
    final stats = fcController.getStats();
    final totalCards = stats['total'] as int;
    final favorites = stats['favorites'] as int;
    final reviewed = stats['reviewed'] as int;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HomeHeader(),
                const SizedBox(height: AppSizes.spacingXXL),
                StatsSummaryRow(
                  totalDecks: decks.length,
                  totalCards: totalCards,
                  favorites: favorites,
                  reviewed: reviewed,
                ),
                const SizedBox(height: AppSizes.spacingXXL),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.paddingPage),
                  child: Row(
                    children: [
                      Text(
                        'My Topics',
                        style: GoogleFonts.poppins(
                          fontSize: AppSizes.fontXXL,
                          fontWeight: FontWeight.w700,
                          color:
                              Theme.of(context).colorScheme.onSurface,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${decks.length} topics',
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          color: Theme.of(context)
                              .colorScheme
                              .onSurface
                              .withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSizes.spacingL),
              ],
            ),
          ),

          // Deck list or empty state
          if (decks.isEmpty)
            SliverFillRemaining(
              child: EmptyStateWidget(
                icon: Icons.layers_outlined,
                title: AppStrings.noDecksTitle,
                subtitle: AppStrings.noDecksSubtitle,
                actionLabel: AppStrings.createDeck,
                onAction: () => _showAddDeckSheet(context),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (_, i) {
                  final deck = decks[i];
                  final cards = fcController.getCardsByDeck(deck.id);
                  return DeckCardWidget(
                    deck: deck,
                    cards: cards,
                    animationDelay: i * 60,
                    onStudy: () => Navigator.of(context).pushNamed(
                      AppRoutes.study,
                      arguments: deck.id,
                    ),
                    onViewCards: () => Navigator.of(context).pushNamed(
                      AppRoutes.flashcardList,
                      arguments: deck.id,
                    ),
                    onEdit: () => _showEditDeckSheet(context, deck),
                    onDelete: () => _deleteDeck(context, deck),
                  );
                },
                childCount: decks.length,
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
      floatingActionButton: _FabMenu(
        onAddDeck: () => _showAddDeckSheet(context),
        onAddCard: () => Navigator.of(context).pushNamed(
          AppRoutes.addEditFlashcard,
          arguments: <String, dynamic>{'deckId': null, 'flashcard': null},
        ),
      ),
    );
  }

  void _showEditDeckSheet(BuildContext context, DeckModel deck) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddDeckSheet(deck: deck),
    );
  }

  Future<void> _deleteDeck(BuildContext context, DeckModel deck) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: AppStrings.deleteDeck,
      message: AppStrings.deleteDeckMessage,
      confirmLabel: AppStrings.delete,
    );
    if (!confirmed || !context.mounted) return;
    final deckCtrl = context.read<DeckController>();
    final fcCtrl = context.read<FlashcardController>();
    await fcCtrl.deleteCardsByDeck(deck.id);
    await deckCtrl.deleteDeck(deck.id);
    if (context.mounted) {
      AppSnackbar.show(context, AppStrings.deckDeleted, isSuccess: true);
    }
  }
}

// ─── FAB Menu ─────────────────────────────────────────────────────────────────

class _FabMenu extends StatefulWidget {
  const _FabMenu({required this.onAddDeck, required this.onAddCard});

  final VoidCallback onAddDeck;
  final VoidCallback onAddCard;

  @override
  State<_FabMenu> createState() => _FabMenuState();
}

class _FabMenuState extends State<_FabMenu>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  late AnimationController _ctrl;
  late Animation<double> _rotate;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _rotate = Tween(begin: 0.0, end: 0.5).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() => _open = !_open);
    _open ? _ctrl.forward() : _ctrl.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        AnimatedSize(
          duration: const Duration(milliseconds: 200),
          child: _open
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _MiniButton(
                      label: 'New Flashcard',
                      icon: Icons.note_add_rounded,
                      onTap: () {
                        _toggle();
                        widget.onAddCard();
                      },
                    ),
                    const SizedBox(height: 8),
                    _MiniButton(
                      label: 'New Deck',
                      icon: Icons.create_new_folder_rounded,
                      onTap: () {
                        _toggle();
                        widget.onAddDeck();
                      },
                    ),
                    const SizedBox(height: 12),
                  ],
                )
              : const SizedBox.shrink(),
        ),
        FloatingActionButton(
          onPressed: _toggle,
          backgroundColor: cs.primary,
          foregroundColor: Colors.white,
          elevation: 4,
          child: AnimatedBuilder(
            animation: _rotate,
            builder: (_, child) => Transform.rotate(
              angle: _rotate.value * 3.14159,
              child: child,
            ),
            child: const Icon(Icons.add_rounded, size: 28),
          ),
        ),
      ],
    );
  }
}

class _MiniButton extends StatelessWidget {
  const _MiniButton(
      {required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: cs.onSurface,
            ),
          ),
        ),
        const SizedBox(width: 8),
        FloatingActionButton.small(
          heroTag: label,
          onPressed: onTap,
          backgroundColor: cs.primary,
          foregroundColor: Colors.white,
          child: Icon(icon, size: 18),
        ),
      ],
    );
  }
}

// ─── Add/Edit Deck Sheet ──────────────────────────────────────────────────────

class _AddDeckSheet extends StatefulWidget {
  const _AddDeckSheet({this.deck});

  final DeckModel? deck;

  @override
  State<_AddDeckSheet> createState() => _AddDeckSheetState();
}

class _AddDeckSheetState extends State<_AddDeckSheet> {
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  String _category = 'General';
  final _formKey = GlobalKey<FormState>();
  static const _uuid = Uuid();

  @override
  void initState() {
    super.initState();
    if (widget.deck != null) {
      _titleCtrl.text = widget.deck!.title;
      _descCtrl.text = widget.deck!.description;
      _category = widget.deck!.category;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final deckCtrl = context.read<DeckController>();
    if (widget.deck == null) {
      await deckCtrl.addDeck(DeckModel(
        id: _uuid.v4(),
        title: _titleCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        category: _category,
        createdAt: DateTime.now(),
      ));
    } else {
      await deckCtrl.updateDeck(widget.deck!.copyWith(
        title: _titleCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        category: _category,
      ));
    }
    if (mounted) {
      Navigator.of(context).pop();
      AppSnackbar.show(
        context,
        widget.deck == null ? AppStrings.deckAdded : AppStrings.deckUpdated,
        isSuccess: true,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isEdit = widget.deck != null;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 24,
              offset: const Offset(0, -4),
            ),
          ],
          border: Border(
            top: BorderSide(
              color: cs.outline.withOpacity(0.12),
              width: 1.5,
            ),
          ),
        ),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top drag indicator
                Center(
                  child: Container(
                    width: 36,
                    height: 5,
                    decoration: BoxDecoration(
                      color: cs.onSurface.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                
                // Title
                Row(
                  children: [
                    Icon(
                      isEdit ? Icons.edit_note_rounded : Icons.create_new_folder_rounded,
                      color: cs.primary,
                      size: 26,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isEdit ? 'Edit Deck Info' : 'Create New Deck',
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: cs.onSurface,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Title Input
                TextFormField(
                  controller: _titleCtrl,
                  style: GoogleFonts.poppins(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: AppStrings.deckTitle,
                    hintText: AppStrings.deckTitleHint,
                    prefixIcon: const Icon(Icons.title_rounded, size: 18),
                  ),
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? 'Title is required' : null,
                  textCapitalization: TextCapitalization.words,
                ),
                const SizedBox(height: 16),

                // Description Input
                TextFormField(
                  controller: _descCtrl,
                  style: GoogleFonts.poppins(fontSize: 14),
                  decoration: InputDecoration(
                    labelText: AppStrings.deckDescription,
                    hintText: AppStrings.deckDescriptionHint,
                    prefixIcon: const Icon(Icons.description_rounded, size: 18),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 20),

                // Category Section
                Text(
                  'Select Category',
                  style: GoogleFonts.outfit(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: cs.onSurface.withOpacity(0.65),
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: AppStrings.categories.map((cat) {
                    final sel = cat == _category;
                    return ChoiceChip(
                      label: Text(cat),
                      selected: sel,
                      onSelected: (_) => setState(() => _category = cat),
                      selectedColor: cs.primary.withOpacity(0.12),
                      labelStyle: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: sel ? FontWeight.w600 : FontWeight.w500,
                        color: sel ? cs.primary : cs.onSurface.withOpacity(0.7),
                      ),
                      side: BorderSide(
                        color: sel ? cs.primary.withOpacity(0.4) : cs.outline.withOpacity(0.2),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 28),

                // Action Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _save,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: cs.primary,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(isEdit ? Icons.check_circle_rounded : Icons.add_circle_rounded, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          isEdit ? 'Save Changes' : 'Create Deck',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w700,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
