import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/widgets/glass_container.dart';

class StatsSummaryRow extends StatelessWidget {
  const StatsSummaryRow({
    super.key,
    required this.totalDecks,
    required this.totalCards,
    required this.favorites,
    required this.reviewed,
  });

  final int totalDecks;
  final int totalCards;
  final int favorites;
  final int reviewed;

  @override
  Widget build(BuildContext context) {
    final stats = [
      _StatItem(Icons.layers_rounded, totalDecks.toString(), AppStrings.totalDecks),
      _StatItem(Icons.style_rounded, totalCards.toString(), AppStrings.totalCards),
      _StatItem(Icons.favorite_rounded, favorites.toString(), AppStrings.favorites),
      _StatItem(Icons.check_circle_rounded, reviewed.toString(), AppStrings.reviewed),
    ];

    return SizedBox(
      height: 90,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: AppSizes.paddingPage),
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemCount: stats.length,
        itemBuilder: (context, i) {
          final item = stats[i];
          return _StatCard(item: item).animate().fadeIn(
                delay: Duration(milliseconds: 80 * i),
                duration: const Duration(milliseconds: 400),
              );
        },
      ),
    );
  }
}

class _StatItem {
  final IconData icon;
  final String value;
  final String label;

  const _StatItem(this.icon, this.value, this.label);
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.item});

  final _StatItem item;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return GlassContainer(
      width: 80,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      borderRadius: AppSizes.radiusMedium,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(item.icon, color: cs.primary, size: AppSizes.iconM),
          const SizedBox(height: 4),
          Text(
            item.value,
            style: GoogleFonts.poppins(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: cs.onSurface,
            ),
          ),
          Text(
            item.label,
            style: GoogleFonts.poppins(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: cs.onSurface.withOpacity(0.5),
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
