import 'package:shared_preferences/shared_preferences.dart';
class SessionService {
  SessionService._();
  static late SharedPreferences _prefs;
  static bool _loggedIn = false;
  static String _name = '';
  static String _email = '';
  static String _phone = '';
  static String _farmName = '';
  static String _password = '';

  static Future<void> initialize() async {
    _prefs = await SharedPreferences.getInstance();

    _name = _prefs.getString('name') ?? '';
    _email = _prefs.getString('email') ?? '';
    _phone = _prefs.getString('phone') ?? '';
    _farmName = _prefs.getString('farmName') ?? '';
    _password = _prefs.getString('password') ?? '';
  }

  static bool get isRegistered {
    return _email.isNotEmpty && _password.isNotEmpty;
  }

  static bool get isLoggedIn => _loggedIn;

  static String get name => _name;
  static String get email => _email;
  static String get phone => _phone;
  static String get farmName => _farmName;
  static String get password => _password;

  static Future<void> register({
    required String name,
    required String email,
    required String phone,
    required String farmName,
    required String password,
  }) async {
    _name = name.trim();
    _email = email.trim();
    _phone = phone.trim();
    _farmName = farmName.trim();
    _password = password;
    await _prefs.setString('name', _name);
    await _prefs.setString('email', _email);
    await _prefs.setString('phone', _phone);
    await _prefs.setString('farmName', _farmName);
    await _prefs.setString('password', _password);

    _loggedIn = false;
  }
  static bool login(String email, String password) {
    if (!isRegistered) {
      return false;
    }

    final enteredEmail = email.trim().toLowerCase();
    final registeredEmail = _email.trim().toLowerCase();

    final valid =
        enteredEmail == registeredEmail &&
            password == _password;
    if (valid) {
      _loggedIn = true;
    }
    return valid;
  }
  static void logout() {
    _loggedIn = false;
  }
}