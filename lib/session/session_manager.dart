
import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static final SessionManager _sessionManager = SessionManager.internal();

  factory SessionManager() => _sessionManager;

  SessionManager.internal();

  late SharedPreferences sharedPreferences;

  Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  final String onboardingData = 'onboardingData';
  final String firstTimeUser = 'firstTimeUser';
  final String userId = 'userId';


  set onboardingDataVal(String val) => sharedPreferences.setString(onboardingData, val);
  String get onboardingDataVal => sharedPreferences.getString(onboardingData) ?? "";
  set firstTimeUserVal(String val) => sharedPreferences.setString(firstTimeUser, val);
  String get firstTimeUserVal => sharedPreferences.getString(firstTimeUser) ?? "";
  set userIdVal(String val) => sharedPreferences.setString(userId, val);
  String get userIdVal => sharedPreferences.getString(userId) ?? "";
}
