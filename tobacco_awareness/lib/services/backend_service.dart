import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Central backend service configuration and in-memory auth state.
/// AuthService sets the token after login/logout.
class BackendService {
  /// Reads BACKEND_URL from .env file.
  /// - During local development: set BACKEND_URL=http://localhost:8000
  /// - On Android Emulator, 'localhost' / '127.0.0.1' is automatically mapped to '10.0.2.2'
  /// - For production APK:       set BACKEND_URL=https://your-app.onrender.com
  static String get baseUrl {
    var url = dotenv.env['BACKEND_URL'] ?? '';
    if (url.isEmpty || url.contains('your-app-name.onrender.com')) {
      url = 'http://localhost:8000';
    }

    // Strip trailing slashes
    while (url.endsWith('/')) {
      url = url.substring(0, url.length - 1);
    }

    // On Android (emulator), automatically map 'localhost' and '127.0.0.1' to '10.0.2.2'
    if (!kIsWeb && Platform.isAndroid) {
      if (url.contains('localhost')) {
        url = url.replaceAll('localhost', '10.0.2.2');
      } else if (url.contains('127.0.0.1')) {
        url = url.replaceAll('127.0.0.1', '10.0.2.2');
      }
    }

    return url;
  }

  // In-memory auth state (set by AuthService after login/restore)
  static String? _token;
  static String? _userId;

  static String? get token => _token;
  static String? get userId => _userId;

  static void setAuth(String? token, String? userId) {
    _token = token;
    _userId = userId;
    debugPrint('BackendService auth set: userId=$userId, hasToken=${token != null}');
  }

  static Map<String, String> headers({String? token}) {
    final t = token ?? _token;
    final h = <String, String>{'Content-Type': 'application/json'};
    if (t != null) {
      h['Authorization'] = 'Bearer $t';
    }
    return h;
  }
}
