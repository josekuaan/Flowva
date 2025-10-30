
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


  set onboardingDataVal(String val) => sharedPreferences.setString(onboardingData, val);
  String get onboardingDataVal => sharedPreferences.getString(onboardingData) ?? "";

}
