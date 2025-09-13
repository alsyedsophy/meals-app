import 'package:shared_preferences/shared_preferences.dart';

class OnBordingServices {
  static late SharedPreferences sharedPreferences;

  static Future initializeSharedPrefrenceStorage() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static bool isFirstTime() {
    return sharedPreferences.getBool('isFirstTime') ?? true;
  }

  static setFirstTime() {
    sharedPreferences.setBool('isFirstTime', false);
  }
}
