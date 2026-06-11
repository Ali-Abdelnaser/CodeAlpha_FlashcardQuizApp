import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../controllers/app_controller.dart';
import '../../controllers/deck_controller.dart';
import '../../controllers/flashcard_controller.dart';
import '../../core/constants/app_sizes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/widgets/confirm_dialog.dart';
import '../../core/widgets/app_snackbar.dart';
import '../../core/services/local_storage_service.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final appCtrl = context.watch<AppController>();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(
              AppStrings.settings,
              style: GoogleFonts.poppins(
                  fontSize: 22, fontWeight: FontWeight.w700),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(AppSizes.paddingPage),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Appearance section
                _SectionTitle('Appearance'),
                _SettingsTile(
                  icon: Icons.dark_mode_rounded,
                  iconColor: cs.primary,
                  title: AppStrings.darkMode,
                  subtitle: AppStrings.darkModeSubtitle,
                  trailing: Switch(
                    value: isDark,
                    onChanged: (_) => appCtrl.toggleTheme(),
                    activeTrackColor: cs.primary,
                  ),
                ),

                const SizedBox(height: 16),

                // Data section
                _SectionTitle('Data'),
                _SettingsTile(
                  icon: Icons.refresh_rounded,
                  iconColor: const Color(0xFF10B981),
                  title: AppStrings.resetSampleData,
                  subtitle: AppStrings.resetSampleDataSubtitle,
                  onTap: () => _resetSampleData(context),
                ),
                _SettingsTile(
                  icon: Icons.delete_forever_rounded,
                  iconColor: cs.error,
                  title: AppStrings.clearAllData,
                  subtitle: AppStrings.clearAllDataSubtitle,
                  onTap: () => _clearAll(context),
                  danger: true,
                ),

                const SizedBox(height: 16),

                // About section
                _SectionTitle('About'),
                _SettingsTile(
                  icon: Icons.info_outline_rounded,
                  iconColor: cs.secondary,
                  title: AppStrings.aboutApp,
                  subtitle: AppStrings.aboutSubtitle,
                ),
                _SettingsTile(
                  icon: Icons.tag_rounded,
                  iconColor: cs.tertiary,
                  title: 'Version',
                  subtitle: AppStrings.version,
                ),

                const SizedBox(height: 80),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _resetSampleData(BuildContext context) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'Reset Sample Data?',
      message:
          'This will restore the default Flutter Basics and Programming Basics decks.',
      confirmLabel: 'Reset',
      isDangerous: false,
    );
    if (!confirmed || !context.mounted) return;

    final deckCtrl = context.read<DeckController>();
    final fcCtrl = context.read<FlashcardController>();
    await deckCtrl.resetSampleData(fcCtrl.flashcards);
    await fcCtrl.loadAfterReset();
    if (context.mounted) {
      AppSnackbar.show(context, 'Sample data restored!', isSuccess: true);
    }
  }

  Future<void> _clearAll(BuildContext context) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: AppStrings.clearAllConfirmTitle,
      message: AppStrings.clearAllConfirmMessage,
      confirmLabel: AppStrings.clearAll,
    );
    if (!confirmed || !context.mounted) return;

    final deckCtrl = context.read<DeckController>();
    final fcCtrl = context.read<FlashcardController>();

    final storage = LocalStorageService();
    await storage.init();
    await storage.clearAllData();

    await deckCtrl.clearAll();
    await fcCtrl.clearAll();

    if (context.mounted) {
      AppSnackbar.show(context, 'All data cleared.', isSuccess: true);
    }
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.title);

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, left: 4),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: Theme.of(context).colorScheme.onSurface.withOpacity(0.4),
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
    this.danger = false,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: cs.surface,
        borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
        border: Border.all(color: cs.outline.withOpacity(0.12), width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: ListTile(
          onTap: onTap,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          leading: Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.10),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: AppSizes.iconM),
          ),
          title: Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: danger ? cs.error : cs.onSurface,
            ),
          ),
          subtitle: Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 11,
              color: cs.onSurface.withOpacity(0.5),
              height: 1.4,
            ),
          ),
          trailing: trailing ??
              (onTap != null
                  ? Icon(Icons.chevron_right_rounded,
                      color: cs.onSurface.withOpacity(0.3), size: 18)
                  : null),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMedium),
          ),
        ),
      ),
    );
  }
}
