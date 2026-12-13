import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final prefsProvider = Provider<SharedPreferences>(
      (ref) => throw UnimplementedError(),
);

class AuthController extends ChangeNotifier {
  AuthController(this._prefs)
      : _isLoggedIn = _prefs.getBool('isLoggedIn') ?? false;

  final SharedPreferences _prefs;
  bool _isLoggedIn;

  bool get isLoggedIn => _isLoggedIn;
  String get email => _prefs.getString('email') ?? '';

  Future<void> login(String email) async {
    await _prefs.setString('email', email);
    await _prefs.setBool('isLoggedIn', true);
    _isLoggedIn = true;
    notifyListeners();
  }

  Future<void> logout() async {
    await _prefs.setBool('isLoggedIn', false);
    _isLoggedIn = false;
    notifyListeners();
  }
}

final authProvider = Provider<AuthController>((ref) {
  final auth = AuthController(ref.watch(prefsProvider));
  ref.onDispose(auth.dispose);
  return auth;
});

