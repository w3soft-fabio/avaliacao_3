import 'dart:io';
import 'package:flutter/foundation.dart';

class ApiConfig {
  static const _urlInformada = String.fromEnvironment('API_URL');

  /// Web, desktop e simulador iOS: http://localhost:3000
  /// Emulador Android: http://10.0.2.2:3000
  /// Celular Android via USB:
  ///   adb reverse tcp:3000 tcp:3000
  ///   flutter run --dart-define=API_URL=http://localhost:3000
  static String get baseUrl {
    if (_urlInformada.isNotEmpty) return _urlInformada;
    if (kIsWeb) return 'http://localhost:3000';
    if (Platform.isAndroid) return 'http://10.0.2.2:3000';
    return 'http://localhost:3000';
  }
}
