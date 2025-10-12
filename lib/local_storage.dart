import 'package:shared_preferences/shared_preferences.dart';
import 'package:snapmart/utils/constant/texts.dart';

class LocalStorage{
  /*loadTheme start here*/
  static Future<bool>loadTheme() async {
    final prefs=await SharedPreferences.getInstance();
    return prefs.getBool(UText.themeKey)??false;
  }
  /*loadTheme end here*/
/*saveTheme start here*/
  static Future<bool>saveTheme(bool isDark) async {
    final prefs=await SharedPreferences.getInstance();
    return prefs.setBool(UText.themeKey, isDark);
  }
/*saveTheme end here*/

/*saveLanguage start here*/
static Future<void> saveLanguage(String langCode) async {
  final prefs = await SharedPreferences.getInstance();
  prefs.setString(UText.languageKey,langCode);
}
/*saveLanguage end here*/
/*getLanguage start here*/
static Future<String?> getLanguage() async {
final prefs = await SharedPreferences.getInstance();
return prefs.getString(UText.languageKey);
}
/*getLanguage end here*/

}