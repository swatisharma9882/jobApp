// lib/core/storage/app_storage.dart

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../model/response_model/user_location.dart';

class AppStorage {
  static final AppStorage _instance = AppStorage._internal();
  late SharedPreferences _prefs;

  factory AppStorage() {
    return _instance;
  }

  AppStorage._internal();

  static const String _tokenKey = 'auth_token';
  static const String _userLocation = 'user_location';
  static const String _isLoggedIn = 'isLoggedIn';
  static const String _profilePhoto = 'profilePhoto';
  static const String _userId = 'userId';
  static const String _userName = 'userName';
  static const String _userEmail = 'userEmail';
  static const String _languageCode = 'language_code';
  static const String _notificationCount = 'notification_count';
  static const String _notifyAdmin = 'notify_admin';
  static const String _notifyJob = 'notify_job';

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  Future<void> saveLanguage(String langCode) async {
    await _prefs.setString(_languageCode, langCode);
  }

  String? getLanguage() {
    return _prefs.getString(_languageCode);
  }

  Future<void> saveUserId(String userId) async {
    await _prefs.setString(_userId, userId);
  }

  String? getUserId() => _prefs.getString(_userId);

  Future<void> saveUserName(String name) async {
    await _prefs.setString(_userName, name);
  }

  String? getUserName() => _prefs.getString(_userName);

  Future<void> saveUserEmail(String email) async {
    await _prefs.setString(_userEmail, email);
  }

  String? getUserEmail() => _prefs.getString(_userEmail);

  Future<void> saveToken(String token) async {
    await _prefs.remove(_tokenKey);
    await _prefs.setString(_tokenKey, token);
  }

  String? getToken() {
    return _prefs.getString(_tokenKey);
  }

  Future<void> saveProfile(String profile) async {
    await _prefs.setString(_profilePhoto, profile);
  }

  String? getProfile() {
    return _prefs.getString(_profilePhoto);
  }

  Future<void> setLoggedIn(bool isLogged) async {
    await _prefs.setBool(_isLoggedIn, isLogged);
  }

  bool? getLoggedIn() {
    return _prefs.getBool(_isLoggedIn);
  }

  Future<void> saveLocation(UserLocation location) async {
    final locationJson = jsonEncode(location.toJson());
    await _prefs.setString(_userLocation, locationJson);
  }

  Future<UserLocation?> getLocation() async {
    final locationString = _prefs.getString(_userLocation);
    if (locationString == null) return null;
    final json = jsonDecode(locationString);
    return UserLocation.fromJson(json);
  }

  Future<void> saveNotificationCount(int count) async {
    await _prefs.setInt(_notificationCount, count);
  }

  int getNotificationCount() {
    return _prefs.getInt(_notificationCount) ?? 0;
  }

  Future<void> increaseNotificationCount() async {
    int current = _prefs.getInt(_notificationCount) ?? 0;
    current++;
    await _prefs.setInt(_notificationCount, current);
  }

  Future<void> resetNotificationCount() async {
    await _prefs.setInt(_notificationCount, 0);
  }

  // Optional: Clear all data (logout, etc.)
  Future<void> clearAll() async {
    await _prefs.clear();
  }

  Future<void> saveNotificationPreferences({required int admin, required int job}) async {
    await _prefs.setInt(_notifyAdmin, admin);
    await _prefs.setInt(_notifyJob, job);
  }

  int getAdminNotificationPref() {
    return _prefs.getInt(_notifyAdmin) ?? 1;
  }

  int getJobNotificationPref() {
    return _prefs.getInt(_notifyJob) ?? 1;
  }
}
