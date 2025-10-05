import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefHelper{
  static const String _tokenKey='token';
  static const String _userKey="user";
  /*saveToken start here*/
  static Future<void> saveToken(String token) async{
    final prefs= await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey,token);
  }
/*saveToken end here*/
  /*getToken start here*/
  static Future<String?> getToken() async{
    final prefs= await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }
/*getToken end here*/
/*saveUser start here*/
  static Future<void> saveUser(String userData) async{
    final prefs= await SharedPreferences.getInstance();
    await prefs.setString(_userKey,userData);
  }
/*saveUser end here*/
/*getUser start here*/
  static Future<String?> getUser() async{
    final prefs= await SharedPreferences.getInstance();
    return prefs.getString(_userKey);
  }
/*getUser end here*/
/*clearAll start here*/
  static Future<void> clearAll() async{
    final prefs= await SharedPreferences.getInstance();
    await prefs.clear();
  }
/*clearAll end here*/
}