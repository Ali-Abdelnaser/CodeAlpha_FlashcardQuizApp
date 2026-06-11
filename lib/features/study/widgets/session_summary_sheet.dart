import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/primary_button.dart';

class SessionSummarySheet extends StatelessWidget {
  const SessionSummarySheet({
    super.key,
    required this.reviewed,
    required this.correct,
    required this.wrong,
    required this.accuracy,
    required this.onStudyAgain,
    required this.onGoHome,
  });

  final int reviewed;
  final int correct;
  final int wrong;
  final double accuracy;
  final VoidCallback onStudyAgain;
  final VoidCallback onGoHome;

  static Future<void> show(
    BuildContext context, {
    required int reviewed,
    required int correct,
    required int wrong,
    required double accuracy,
    required VoidCallback onStudyAgain,
    required VoidCallback onGoHome,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: false,
      enableDrag: false,
      builder: (_) => SessionSummarySheet(
        reviewed: reviewed,
        correct: correct,
        wrong: wrong,
        accuracy: accuracy,
        onStudyAgain: onStudyAgain,
        onGoHome: onGoHome,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final pct = (accuracy * 100).round();

    Color accentColor;
    String emoji;
    if (pct >= 80) {
      accentColor = AppColors.easyColor;
      emoji = '🎉';
    } else if (pct >= 50) {
      accentColor = AppColors.mediumColor;
      emoji = '👍';
    } else {
      accentColor = AppColors.hardColor;
      emoji = '💪';
    }

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius:
            const BorderRadius.vertical(top: Radius.circular(AppSizes.radiusXL)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, -8),
          ),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 40),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: cs.outline.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),

          Text(
            '$emoji ${AppStrings.sessionComplete}',
            style: GoogleFonts.poppins(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: cs.onSurface,
            ),
          ),

          const SizedBox(height: 24),

          // Accuracy circle
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 100,
                height: 100,
                child: CircularProgressIndicator(
                  value: accuracy,
                  strokeWidth: 8,
                  backgroundColor: accentColor.withOpacity(0.12),
                  valueColor: AlwaysStoppedAnimation<Color>(accentColor),
                  strokeCap: StrokeCap.round,
                ),
              ),
              Text(
                '$pct%',
                style: GoogleFonts.poppins(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: accentColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.accuracy,
            style: GoogleFonts.poppins(
              fontSize: 13,
              color: cs.onSurface.withOpacity(0.5),
            ),
          ),

          const SizedBox(height: 24),

          // Stats row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _StatItem(
                  label: AppStrings.cardsReviewed,
                  value: reviewed.toString(),
                  color: cs.primary),
              _StatItem(
                  label: AppStrings.correctAnswers,
                  value: correct.toString(),
                  color: AppColors.easyColor),
              _StatItem(
                  label: AppStrings.wrongAnswers,
                  value: wrong.toString(),
                  color: AppColors.hardColor),
            ],
          ),

          const SizedBox(height: 28),

          PrimaryButton(
            label: AppStrings.studyAgain,
            icon: Icons.refresh_rounded,
            onPressed: () {
              Navigator.of(context).pop();
              onStudyAgain();
            },
          ),

          const SizedBox(height: 10),

          SizedBox(
            width: double.infinity,
            height: AppSizes.buttonHeight,
            child: OutlinedButton.icon(
              onPressed: () {
                Navigator.of(context).pop();
                onGoHome();
              },
              icon: const Icon(Icons.home_rounded, size: 18),
              label: Text(
                AppStrings.backToHome,
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem(
      {required this.label, required this.value, required this.color});

  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: GoogleFonts.poppins(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: color,
          ),
        ),
        Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 11,
            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
          ),
        ),
      ],
    );
  }
}
