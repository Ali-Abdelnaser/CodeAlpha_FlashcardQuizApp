import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../controllers/app_controller.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/constants/app_strings.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSizes.paddingPage,
          AppSizes.spacingXL,
          AppSizes.paddingPage,
          0,
        ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.hello,
                  style: GoogleFonts.poppins(
                    fontSize: AppSizes.fontL,
                    fontWeight: FontWeight.w400,
                    color: cs.onSurface.withOpacity(0.55),
                  ),
                ),
                Text(
                  AppStrings.homeSubtitle,
                  style: GoogleFonts.poppins(
                    fontSize: AppSizes.fontXXL,
                    fontWeight: FontWeight.w700,
                    color: cs.onSurface,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          // Theme toggle
          Consumer<AppController>(
            builder: (_, ctrl, __) => GestureDetector(
              onTap: ctrl.toggleTheme,
              child: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: cs.primary.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: cs.primary.withOpacity(0.15),
                    width: 1,
                  ),
                ),
                child: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  color: cs.primary,
                  size: AppSizes.iconM,
                ),
              ),
            ),
          ),
        ],
      ),
    ),);
  }
}
