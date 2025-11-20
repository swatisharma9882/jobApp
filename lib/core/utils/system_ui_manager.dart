import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SystemUiManager with WidgetsBindingObserver {
  static final SystemUiManager _instance = SystemUiManager._internal();

  factory SystemUiManager() => _instance;

  SystemUiManager._internal();

  void init() {
    WidgetsBinding.instance.addObserver(this);
    _setSystemUiWhite();
  }

  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
  }

  @override
  void didChangeMetrics() {
    // Called when keyboard opens or closes
    _setSystemUiWhite();
  }

  void _setSystemUiWhite() {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        systemNavigationBarColor: Colors.white,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
  }
}
