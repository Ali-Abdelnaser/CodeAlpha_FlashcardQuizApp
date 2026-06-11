import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../controllers/flashcard_controller.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/glass_container.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fcCtrl = context.watch<FlashcardController>();
    final stats = fcCtrl.getStats();

    final total = stats['total'] as int;
    final reviewed = stats['reviewed'] as int;
    final correct = stats['correct'] as int;
    final wrong = stats['wrong'] as int;
    final accuracy = stats['accuracy'] as double;
    final favorites = stats['favorites'] as int;
    final easy = stats['easy'] as int;
    final medium = stats['medium'] as int;
    final hard = stats['hard'] as int;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            pinned: false,
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              AppStrings.stats,
              style: GoogleFonts.poppins(
                  fontSize: 22, fontWeight: FontWeight.w700),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSizes.paddingPage),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Accuracy circle card
                GlassContainer(
                  padding: const EdgeInsets.all(24),
                  borderRadius: AppSizes.radiusXL,
                  child: Column(
                    children: [
                      Text(
                        'Overall Accuracy',
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: cs.onSurface.withOpacity(0.6),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 120,
                            height: 120,
                            child: CircularProgressIndicator(
                              value: accuracy,
                              strokeWidth: 10,
                              backgroundColor: cs.primary.withOpacity(0.10),
                              valueColor:
                                  AlwaysStoppedAnimation<Color>(cs.primary),
                              strokeCap: StrokeCap.round,
                            ),
                          ),
                          Column(
                            children: [
                              Text(
                                '${(accuracy * 100).round()}%',
                                style: GoogleFonts.poppins(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: cs.primary,
                                ),
                              ),
                              Text(
                                'Accuracy',
                                style: GoogleFonts.poppins(
                                  fontSize: 11,
                                  color: cs.onSurface.withOpacity(0.45),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _MiniStat(
                              label: 'Correct',
                              value: correct.toString(),
                              color: AppColors.easyColor),
                          _MiniStat(
                              label: 'Wrong',
                              value: wrong.toString(),
                              color: AppColors.hardColor),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Main stats grid
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.4,
                  children: [
                    _StatCard(
                      icon: Icons.style_rounded,
                      label: 'Total Cards',
                      value: total.toString(),
                      color: cs.primary,
                    ),
                    _StatCard(
                      icon: Icons.check_circle_rounded,
                      label: 'Reviewed',
                      value: reviewed.toString(),
                      color: AppColors.lightSecondary,
                    ),
                    _StatCard(
                      icon: Icons.favorite_rounded,
                      label: 'Favorites',
                      value: favorites.toString(),
                      color: Colors.red,
                    ),
                    _StatCard(
                      icon: Icons.school_rounded,
                      label: 'Total Answered',
                      value: (correct + wrong).toString(),
                      color: AppColors.lightAccent,
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Difficulty breakdown
                GlassContainer(
                  padding: const EdgeInsets.all(20),
                  borderRadius: AppSizes.radiusLarge,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'By Difficulty',
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: cs.onSurface,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _ProgressBarRow(
                        label: 'Easy',
                        count: easy,
                        total: total,
                        color: AppColors.easyColor,
                      ),
                      const SizedBox(height: 10),
                      _ProgressBarRow(
                        label: 'Medium',
                        count: medium,
                        total: total,
                        color: AppColors.mediumColor,
                      ),
                      const SizedBox(height: 10),
                      _ProgressBarRow(
                        label: 'Hard',
                        count: hard,
                        total: total,
                        color: AppColors.hardColor,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat(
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
            fontSize: 12,
            color:
                Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard(
      {required this.icon,
      required this.label,
      required this.value,
      required this.color});

  final IconData icon;
  final String label;
  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: const EdgeInsets.all(16),
      borderRadius: AppSizes.radiusMedium,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: AppSizes.iconM),
          const SizedBox(height: 8),
          Text(
            value,
            style: GoogleFonts.poppins(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color:
                  Theme.of(context).colorScheme.onSurface.withOpacity(0.5),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProgressBarRow extends StatelessWidget {
  const _ProgressBarRow(
      {required this.label,
      required this.count,
      required this.total,
      required this.color});

  final String label;
  final int count;
  final int total;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final pct = total == 0 ? 0.0 : count / total;

    return Row(
      children: [
        SizedBox(
          width: 60,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: pct,
              minHeight: 8,
              backgroundColor: color.withOpacity(0.10),
              valueColor: AlwaysStoppedAnimation<Color>(color),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          count.toString(),
          style: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: cs.onSurface.withOpacity(0.7),
          ),
        ),
      ],
    );
  }
}
