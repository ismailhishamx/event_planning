import 'package:event_planning/providers/app_language_provider.dart';
import 'package:event_planning/ui/tabs/home/event_widget.dart';
import 'package:event_planning/utils/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import 'package:event_planning/l10n/app_localizations.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../utils/assets_manager/assets.gen.dart';

class HomeTab extends StatefulWidget {
  const HomeTab({super.key});

  @override
  State<HomeTab> createState() => _HomeTabState();
}
final List<String> filters = ['All', 'Sport', 'Birthday'];
int selectedFilter = 0;
class _HomeTabState extends State<HomeTab> {
  @override
  Widget build(BuildContext context) {


    var languageProvider = Provider.of<AppLanguageProvider>(context);

    var h = MediaQuery.of(context).size.height;
    // var w = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.blueBackground,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        toolbarHeight: h * 0.20,
        systemOverlayStyle: SystemUiOverlayStyle.light,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(32))),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(AppLocalizations.of(context)!.welcome_back, style: TextStyle(fontSize: 16)),
            Text('John Safwat', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.location_on_outlined, size: 22),
                SizedBox(width: 8),
                Text('Cairo , Egypt', style: TextStyle(fontSize: 16)),
              ],
            ),
          ],
        ),
        actions: [
          Row(
            children: [
              Icon(Icons.light_mode_outlined, size: 28),
              SizedBox(width: 12),
              InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () {
                  languageProvider.changeLanguage(languageProvider.appLanguage == 'en' ? 'ar' : 'en');
                },
                child: Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                  child: Text(
                    languageProvider.appLanguage == 'en' ? 'EN' : 'AR',
                    style: TextStyle(color: AppColors.blueBackground, fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              SizedBox(width: 16),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 30),

        child: Column(
          children: [
            SizedBox(
              height: 56,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  return ChoiceChip(
                    label: Text(filters[index]),
                    selected: selectedFilter == index,
                    onSelected: (_) {
                      setState(() => selectedFilter = index);
                    },
                  );
                },
              ),
            ),
            EventWidget(title: "This is a Birthday Party", image: Assets.images.birthday.path, day: "21", month: "Nov"),
            EventWidget(title: "Meeting for Updating The Development Method ", image: Assets.images.meeting.path, day: "21", month: "Nov"),
            EventWidget(title: "Meeting for Updating The Development Method ", image: Assets.images.exhibition.path, day: "21", month: "Nov"),
          ],
        ),
      ),
    );
  }
}
