import 'package:event_planning/l10n/app_localizations.dart';
import 'package:event_planning/providers/app_language_provider.dart';
import 'package:event_planning/providers/app_theme_provider.dart';
import 'package:event_planning/ui/tabs/profile/language_bottom_sheet.dart';
import 'package:event_planning/ui/tabs/profile/theme_bottom_sheet.dart';
import 'package:event_planning/utils/app_colors.dart';
import 'package:event_planning/utils/app_styles.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    final languageProvider = Provider.of<AppLanguageProvider>(context);
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final local = AppLocalizations.of(context)!;

    return Scaffold(
      body: Column(
        children: [
          // 1) Header
          _buildHeader(),

          // 2) Language + Theme selectors
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTitle(context, local.language),
                const SizedBox(height: 8),
                _buildSelector(
                  context,
                  text: languageProvider.appLanguage == 'en' ? local.english : local.arabic,
                  sheet: const LanguageBottomSheet(),
                ),
                const SizedBox(height: 16),
                _buildTitle(context, local.theme),
                const SizedBox(height: 8),
                _buildSelector(context, text: themeProvider.appTheme == ThemeMode.dark ? local.dark : local.light, sheet: const ThemeBottomSheet()),
              ],
            ),
          ),

          // 3) Pushes the logout button to the bottom
          const Spacer(),

          // 4) Logout button
          _buildLogoutButton(local),
        ],
      ),
    );
  }

  // Header
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 60, 16, 24),
      decoration: const BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.only(bottomLeft: Radius.circular(60)),
      ),
      child: Row(
        children: [
          const CircleAvatar(radius: 60, backgroundColor: Colors.white, backgroundImage: AssetImage('assets/images/.png')),
          const SizedBox(width: 16),
          // Expanded lets the email wrap instead of overflowing
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'John Safwat',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text('johnsafwat.route@gmail.com', style: TextStyle(color: Colors.white, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Section title ("Language" / "Theme")
  Widget _buildTitle(BuildContext context, String text) {
    return Text(text, style: AppStyles.bold20Primary.copyWith(color: Theme.of(context).colorScheme.onSurface));
  }

  // button to open bottom sheet
  Widget _buildSelector(
    BuildContext context, {
    required String text, // current value shown in the box
    required Widget sheet, // the bottom sheet to open
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        showModalBottomSheet(context: context, builder: (_) => sheet);
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.primaryLight),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(text, style: AppStyles.bold20Primary),
            const Icon(Icons.arrow_drop_down, color: AppColors.primaryLight),
          ],
        ),
      ),
    );
  }

  // logout button
  Widget _buildLogoutButton(AppLocalizations local) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 48),
      child: SizedBox(
        width: double.infinity,
        height: 56,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF5659),
            alignment: Alignment.centerLeft,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          onPressed: () {},
          icon: const Icon(Icons.logout, color: Colors.white),
          label: Text(local.logout, style: const TextStyle(color: Colors.white, fontSize: 20)),
        ),
      ),
    );
  }
}
