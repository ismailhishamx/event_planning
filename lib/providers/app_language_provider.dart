import 'package:material_ui/material_ui.dart';

class AppLanguageProvider extends ChangeNotifier {
  // data
  String appLanguage = 'en';

  // methods
  void changeLanguage(String newLanguage) {
    if (appLanguage == newLanguage) {
      return;
    }
    appLanguage = newLanguage;
    notifyListeners();
  }
}