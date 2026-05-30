// lib/utils/auth_provider.dart
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _userName = '';
  String _userEmail = '';
  String _userDept = 'CS Department';
  String _profilePicPath = '';
  int _totalBookings = 0;
  int _thisWeekBookings = 0;

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;
  String get userEmail => _userEmail;
  String get userDept => _userDept;
  String get profilePicPath => _profilePicPath;
  int get totalBookings => _totalBookings;
  int get thisWeekBookings => _thisWeekBookings;
  String get userInitial => _userName.isNotEmpty ? _userName[0].toUpperCase() : 'U';

  Future<void> loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
    _userName = prefs.getString('userName') ?? '';
    _userEmail = prefs.getString('userEmail') ?? '';
    _userDept = prefs.getString('userDept') ?? 'CS Department';
    _profilePicPath = prefs.getString('profilePicPath') ?? '';
    _totalBookings = prefs.getInt('totalBookings') ?? 0;
    _thisWeekBookings = prefs.getInt('thisWeekBookings') ?? 0;
    notifyListeners();
  }

  Future<bool> register({required String name, required String email, required String password, required String department}) async {
    if (name.isEmpty || email.isEmpty || password.isEmpty) return false;
    if (password.length < 6) return false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('registeredEmail', email);
    await prefs.setString('registeredPassword', password);
    await prefs.setString('registeredName', name);
    await prefs.setString('registeredDept', department);
    _userName = name; _userEmail = email; _userDept = department; _isLoggedIn = true;
    await prefs.setBool('isLoggedIn', true);
    await prefs.setString('userName', name);
    await prefs.setString('userEmail', email);
    await prefs.setString('userDept', department);
    notifyListeners();
    return true;
  }

  Future<bool> login({required String email, required String password}) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('registeredEmail') ?? '';
    final savedPassword = prefs.getString('registeredPassword') ?? '';
    final savedName = prefs.getString('registeredName') ?? '';
    final savedDept = prefs.getString('registeredDept') ?? 'CS Department';

    if (email == savedEmail && password == savedPassword) {
      _userName = savedName; _userEmail = email; _userDept = savedDept; _isLoggedIn = true;
      _totalBookings = prefs.getInt('totalBookings') ?? 0;
      _thisWeekBookings = prefs.getInt('thisWeekBookings') ?? 0;
      await prefs.setBool('isLoggedIn', true);
      await prefs.setString('userName', savedName);
      await prefs.setString('userEmail', email);
      await prefs.setString('userDept', savedDept);
      notifyListeners();
      return true;
    }

    if (email == 'demo@azhly.com' && password == 'demo123') {
      _userName = 'Demo User'; _userEmail = email; _userDept = 'CS Department'; _isLoggedIn = true;
      _totalBookings = 3; _thisWeekBookings = 1;
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> addBooking() async {
    _totalBookings++;
    _thisWeekBookings++;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('totalBookings', _totalBookings);
    await prefs.setInt('thisWeekBookings', _thisWeekBookings);
    notifyListeners();
  }

  Future<void> updateProfile({required String name, required String email, required String department}) async {
    final prefs = await SharedPreferences.getInstance();
    _userName = name; _userEmail = email; _userDept = department;
    await prefs.setString('userName', name);
    await prefs.setString('userEmail', email);
    await prefs.setString('userDept', department);
    await prefs.setString('registeredName', name);
    await prefs.setString('registeredDept', department);
    notifyListeners();
  }

  Future<bool> changePassword({required String oldPassword, required String newPassword}) async {
    final prefs = await SharedPreferences.getInstance();
    final savedPassword = prefs.getString('registeredPassword') ?? '';
    if (oldPassword != savedPassword) return false;
    await prefs.setString('registeredPassword', newPassword);
    return true;
  }

  Future<void> updateProfilePic(String path) async {
    _profilePicPath = path;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('profilePicPath', path);
    notifyListeners();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
    _isLoggedIn = false; _userName = ''; _userEmail = '';
    notifyListeners();
  }
}