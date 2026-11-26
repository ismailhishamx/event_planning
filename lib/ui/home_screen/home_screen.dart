import 'package:event_planning/utils/app_colors.dart';
import 'package:material_ui/material_ui.dart';
import '../../utils/assets_manager/assets.gen.dart';
import '../../l10n/app_localizations.dart';
import '../tabs/favourite/map_tab.dart';
import '../tabs/home/home_tab.dart';
import '../tabs/map/map_tab.dart';
import '../tabs/profile/Profile_tab.dart';

class HomeScreen extends StatefulWidget {
  static const String routeName = 'home_screen';

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectIndex = 0;
  List<Widget> tabs = [HomeTab(), MapTab(), FavouriteTab(), ProfileTab()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8,
        color: Theme.of(context).primaryColor,
        padding: EdgeInsets.zero,
        child: Theme(
          data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
          child: BottomNavigationBar(
            selectedItemColor: AppColors.whiteColor,
            unselectedItemColor: AppColors.whiteColor,
            type: BottomNavigationBarType.fixed,
            currentIndex: selectIndex,
            onTap: (index) {
              selectIndex = index;
              setState(() {});
            },
            items: [
              buildBottomNavigationItem(
                index: 0,
                iconSelectedName: Assets.images.iconSelectedHome.path,
                iconName: Assets.images.home.path,
                label: AppLocalizations.of(context)!.home,
              ),
              buildBottomNavigationItem(
                index: 1,
                iconSelectedName: Assets.images.iconSelectedMap.path,
                iconName: Assets.images.map.path,
                label: AppLocalizations.of(context)!.map,
              ),
              buildBottomNavigationItem(
                index: 2,
                iconSelectedName: Assets.images.iconSelectedFavorite.path,
                iconName: Assets.images.heart.path,
                label: AppLocalizations.of(context)!.favourite,
              ),
              buildBottomNavigationItem(
                index: 3,
                iconSelectedName: Assets.images.iconUserSelected.path,
                iconName: Assets.images.user.path,
                label: AppLocalizations.of(context)!.profile,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primaryLight,
        onPressed: () {
          //Navigate to event screen
          // add event
        },
        child: Icon(Icons.add, color: AppColors.whiteColor, size: 25),

        shape: StadiumBorder(side: BorderSide(color: AppColors.whiteColor, width: 4)),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      body: tabs[selectIndex],
    );
  }

  BottomNavigationBarItem buildBottomNavigationItem({
    required int index,
    required String iconSelectedName,
    required String iconName,
    required String label,
  }) {
    return BottomNavigationBarItem(icon: ImageIcon(AssetImage(selectIndex == index ? iconSelectedName : iconName)), label: label);
  }
}
