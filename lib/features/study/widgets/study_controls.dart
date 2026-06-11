import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';

class StudyControls extends StatelessWidget {
  const StudyControls({
    super.key,
    required this.isAnswerVisible,
    required this.isFirstCard,
    required this.isLastCard,
    required this.isFavorite,
    required this.onShowAnswer,
    required this.onPrevious,
    required this.onNext,
    required this.onCorrect,
    required this.onWrong,
    required this.onFavorite,
    required this.onFinish,
  });

  final bool isAnswerVisible;
  final bool isFirstCard;
  final bool isLastCard;
  final bool isFavorite;
  final VoidCallback onShowAnswer;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onCorrect;
  final VoidCallback onWrong;
  final VoidCallback onFavorite;
  final VoidCallback onFinish;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Show Answer / Correct+Wrong row
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: isAnswerVisible
              ? Row(
                  key: const ValueKey('answer_btns'),
                  children: [
                    Expanded(
                      child: _ActionButton(
                        label: AppStrings.wrong,
                        icon: Icons.close_rounded,
                        color: cs.error,
                        onTap: onWrong,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ActionButton(
                        label: AppStrings.correct,
                        icon: Icons.check_rounded,
                        color: AppColors.lightSuccess,
                        onTap: onCorrect,
                      ),
                    ),
                  ],
                )
              : SizedBox(
                  key: const ValueKey('show_btn'),
                  width: double.infinity,
                  height: AppSizes.buttonHeight,
                  child: ElevatedButton.icon(
                    onPressed: onShowAnswer,
                    icon: const Icon(Icons.visibility_rounded, size: 18),
                    label: Text(
                      AppStrings.showAnswer,
                      style: GoogleFonts.poppins(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
        ),

        const SizedBox(height: 14),

        // Navigation row
        Row(
          children: [
            // Previous
            _NavButton(
              icon: Icons.arrow_back_rounded,
              enabled: !isFirstCard,
              onTap: onPrevious,
            ),
            const SizedBox(width: 10),
            // Favorite
            _FavoriteButton(isFavorite: isFavorite, onTap: onFavorite),
            const SizedBox(width: 10),
            // Next or Finish
            Expanded(
              child: isLastCard
                  ? SizedBox(
                      height: AppSizes.buttonHeightSmall,
                      child: ElevatedButton.icon(
                        onPressed: onFinish,
                        icon:
                            const Icon(Icons.flag_rounded, size: 16),
                        label: Text(
                          AppStrings.finish,
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.lightAccent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                      ),
                    )
                  : _NavButton(
                      icon: Icons.arrow_forward_rounded,
                      enabled: true,
                      onTap: onNext,
                      expand: true,
                    ),
            ),
          ],
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppSizes.buttonHeight,
      child: ElevatedButton.icon(
        onPressed: onTap,
        icon: Icon(icon, size: 18),
        label: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
    this.expand = false,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final child = InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: AppSizes.buttonHeightSmall,
        padding: expand
            ? const EdgeInsets.symmetric(horizontal: 20)
            : const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: enabled
              ? cs.primary.withOpacity(0.12)
              : cs.onSurface.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: enabled
                ? cs.primary.withOpacity(0.2)
                : cs.onSurface.withOpacity(0.08),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 20,
              color: enabled
                  ? cs.primary
                  : cs.onSurface.withOpacity(0.25),
            ),
            if (expand) ...[
              const SizedBox(width: 6),
              Text(
                AppStrings.next,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: enabled ? cs.primary : cs.onSurface.withOpacity(0.25),
                ),
              ),
            ],
          ],
        ),
      ),
    );
    return expand ? Expanded(child: child) : child;
  }
}

class _FavoriteButton extends StatelessWidget {
  const _FavoriteButton({required this.isFavorite, required this.onTap});

  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 40,
        height: AppSizes.buttonHeightSmall,
        decoration: BoxDecoration(
          color: isFavorite
              ? Colors.red.withOpacity(0.12)
              : Theme.of(context).colorScheme.onSurface.withOpacity(0.06),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isFavorite
                ? Colors.red.withOpacity(0.25)
                : Theme.of(context).colorScheme.onSurface.withOpacity(0.08),
            width: 1,
          ),
        ),
        child: Icon(
          isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
          color: isFavorite
              ? Colors.red
              : Theme.of(context).colorScheme.onSurface.withOpacity(0.3),
          size: 18,
        ),
      ),
    );
  }
}
