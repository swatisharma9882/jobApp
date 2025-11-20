import 'package:logger/logger.dart';

class AppLogger {

  AppLogger._internal();

  // Static instance (lazy-initialized)
  static final Logger _instance = Logger();

  // Public accessor
  static Logger get instance => _instance;
}
