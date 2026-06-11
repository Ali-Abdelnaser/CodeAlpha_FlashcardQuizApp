import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../../controllers/deck_controller.dart';
import '../../controllers/flashcard_controller.dart';
import '../../models/flashcard_model.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/app_snackbar.dart';
import '../../core/widgets/primary_button.dart';

class AddEditFlashcardScreen extends StatefulWidget {
  const AddEditFlashcardScreen({
    super.key,
    this.deckId,
    this.flashcard,
  });

  final String? deckId;
  final FlashcardModel? flashcard;

  @override
  State<AddEditFlashcardScreen> createState() =>
      _AddEditFlashcardScreenState();
}

class _AddEditFlashcardScreenState extends State<AddEditFlashcardScreen> {
  final _formKey = GlobalKey<FormState>();
  final _questionCtrl = TextEditingController();
  final _answerCtrl = TextEditingController();
  static const _uuid = Uuid();

  String? _selectedDeckId;
  String _category = 'General';
  String _difficulty = 'Medium';

  bool get _isEdit => widget.flashcard != null;

  @override
  void initState() {
    super.initState();
    if (_isEdit) {
      _questionCtrl.text = widget.flashcard!.question;
      _answerCtrl.text = widget.flashcard!.answer;
      _selectedDeckId = widget.flashcard!.deckId;
      _category = widget.flashcard!.category;
      _difficulty = widget.flashcard!.difficulty;
    } else {
      _selectedDeckId = widget.deckId;
    }
  }

  @override
  void dispose() {
    _questionCtrl.dispose();
    _answerCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final fcCtrl = context.read<FlashcardController>();

    if (_isEdit) {
      final updated = widget.flashcard!.copyWith(
        question: _questionCtrl.text.trim(),
        answer: _answerCtrl.text.trim(),
        deckId: _selectedDeckId!,
        category: _category,
        difficulty: _difficulty,
        updatedAt: DateTime.now(),
      );
      await fcCtrl.updateFlashcard(updated);
      if (mounted) {
        AppSnackbar.show(context, AppStrings.flashcardUpdated, isSuccess: true);
        Navigator.of(context).pop();
      }
    } else {
      final card = FlashcardModel(
        id: _uuid.v4(),
        deckId: _selectedDeckId!,
        question: _questionCtrl.text.trim(),
        answer: _answerCtrl.text.trim(),
        category: _category,
        difficulty: _difficulty,
        isFavorite: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        timesReviewed: 0,
        correctCount: 0,
        wrongCount: 0,
      );
      await fcCtrl.addFlashcard(card);
      if (mounted) {
        AppSnackbar.show(context, AppStrings.flashcardAdded, isSuccess: true);
        Navigator.of(context).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final decks = context.watch<DeckController>().decks;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          _isEdit ? AppStrings.editFlashcard : AppStrings.addFlashcard,
          style: GoogleFonts.poppins(
              fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSizes.paddingPage),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Deck selector
              _SectionLabel('Select Deck'),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: _selectedDeckId,
                decoration: InputDecoration(
                  hintText: AppStrings.selectDeck,
                  prefixIcon:
                      const Icon(Icons.layers_rounded, size: 18),
                ),
                style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: cs.onSurface),
                borderRadius: BorderRadius.circular(16),
                items: decks
                    .map((d) => DropdownMenuItem(
                          value: d.id,
                          child: Text(d.title,
                              style: GoogleFonts.poppins(fontSize: 14)),
                        ))
                    .toList(),
                onChanged: (v) => setState(() => _selectedDeckId = v),
                validator: (v) =>
                    v == null ? 'Please select a deck' : null,
              ),

              const SizedBox(height: AppSizes.spacingXXL),

              // Question
              _SectionLabel('Question'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _questionCtrl,
                decoration: InputDecoration(
                  hintText: AppStrings.questionHint,
                  prefixIcon: const Icon(Icons.help_outline_rounded, size: 18),
                ),
                maxLines: 4,
                minLines: 3,
                validator: (v) =>
                    v == null || v.trim().isEmpty
                        ? 'Question is required'
                        : null,
                textCapitalization: TextCapitalization.sentences,
              ),

              const SizedBox(height: AppSizes.spacingXXL),

              // Answer
              _SectionLabel('Answer'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _answerCtrl,
                decoration: InputDecoration(
                  hintText: AppStrings.answerHint,
                  prefixIcon: const Icon(Icons.lightbulb_outline_rounded,
                      size: 18),
                ),
                maxLines: 5,
                minLines: 3,
                validator: (v) =>
                    v == null || v.trim().isEmpty
                        ? 'Answer is required'
                        : null,
                textCapitalization: TextCapitalization.sentences,
              ),

              const SizedBox(height: AppSizes.spacingXXL),

              // Category
              _SectionLabel('Category'),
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
                    selectedColor: cs.primary.withOpacity(0.15),
                    labelStyle: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: sel ? cs.primary : cs.onSurface.withOpacity(0.7),
                    ),
                    side: BorderSide(
                        color: sel
                            ? cs.primary.withOpacity(0.4)
                            : cs.outline.withOpacity(0.3)),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                  );
                }).toList(),
              ),

              const SizedBox(height: AppSizes.spacingXXL),

              // Difficulty
              _SectionLabel('Difficulty'),
              const SizedBox(height: 10),
              Row(
                children: AppStrings.difficulties.map((diff) {
                  final sel = diff == _difficulty;
                  Color color;
                  if (diff == 'Easy') {
                    color = const Color(0xFF10B981);
                  } else if (diff == 'Hard') {
                    color = const Color(0xFFEF4444);
                  } else {
                    color = const Color(0xFFF59E0B);
                  }
                  return Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () => setState(() => _difficulty = diff),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: sel
                                ? color.withOpacity(0.15)
                                : cs.surface,
                            borderRadius:
                                BorderRadius.circular(AppSizes.radiusMedium),
                            border: Border.all(
                              color: sel
                                  ? color.withOpacity(0.4)
                                  : cs.outline.withOpacity(0.2),
                              width: sel ? 1.5 : 1,
                            ),
                          ),
                          child: Text(
                            diff,
                            textAlign: TextAlign.center,
                            style: GoogleFonts.poppins(
                              fontSize: 13,
                              fontWeight: sel
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              color: sel
                                  ? color
                                  : cs.onSurface.withOpacity(0.6),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: AppSizes.spacingXXXL),

              PrimaryButton(
                label: _isEdit
                    ? AppStrings.updateFlashcard
                    : AppStrings.saveFlashcard,
                onPressed: _save,
                icon: _isEdit ? Icons.save_rounded : Icons.add_rounded,
              ),

              if (!_isEdit) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: AppSizes.buttonHeight,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      AppStrings.cancel,
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
        letterSpacing: 0.3,
      ),
    );
  }
}
