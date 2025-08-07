import 'package:flutter/foundation.dart';

/// UXCam Debug Logger - Provides clean, easy-to-read logging for UXCam operations
class UXCamDebugLogger {
  static const String _prefix = '🎥 UXCam';
  static const String _separator = '==================================================';
  static const String _shortSeparator = '------------------';

  /// Log UXCam initialization events
  static void logInitialization(String message, {Map<String, dynamic>? details}) {
    if (kDebugMode) {
      print('\n$_separator');
      print('$_prefix INIT: $message');
      if (details != null) {
        details.forEach((key, value) {
          print('$_prefix   → $key: $value');
        });
      }
      print(_separator);
    }
  }

  /// Log screen navigation events
  static void logScreenNavigation(String screenName, {String? previousScreen}) {
    if (kDebugMode) {
      print('\n$_prefix 📱 SCREEN: $screenName');
      if (previousScreen != null) {
        print('$_prefix   From: $previousScreen → To: $screenName');
      }
      print('$_prefix   Timestamp: ${DateTime.now().toString().substring(11, 23)}');
    }
  }

  /// Log tab navigation events
  static void logTabNavigation(String tabName, int tabIndex) {
    if (kDebugMode) {
      print('\n$_prefix 🗂️  TAB: $tabName (Index: $tabIndex)');
      print('$_prefix   Timestamp: ${DateTime.now().toString().substring(11, 23)}');
    }
  }

  /// Log sensitive security events
  static void logSecurityEvent(String event, {String? details}) {
    if (kDebugMode) {
      print('\n$_prefix 🔐 SECURITY: $event');
      if (details != null) {
        print('$_prefix   Details: $details');
      }
      print('$_prefix   Timestamp: ${DateTime.now().toString().substring(11, 23)}');
    }
  }

  /// Log occlusion events
  static void logOcclusion(String type, String element) {
    if (kDebugMode) {
      print('\n$_prefix 🙈 OCCLUSION: $type');
      print('$_prefix   Element: $element');
      print('$_prefix   Timestamp: ${DateTime.now().toString().substring(11, 23)}');
    }
  }

  /// Log session management events
  static void logSessionEvent(String event, {String? reason}) {
    if (kDebugMode) {
      print('\n$_prefix 📹 SESSION: $event');
      if (reason != null) {
        print('$_prefix   Reason: $reason');
      }
      print('$_prefix   Timestamp: ${DateTime.now().toString().substring(11, 23)}');
    }
  }

  /// Log general UXCam events
  static void logEvent(String category, String message, {Map<String, dynamic>? data}) {
    if (kDebugMode) {
      print('\n$_prefix ⚡ $category: $message');
      if (data != null) {
        data.forEach((key, value) {
          print('$_prefix   → $key: $value');
        });
      }
      print('$_prefix   Timestamp: ${DateTime.now().toString().substring(11, 23)}');
    }
  }

  /// Log configuration events
  static void logConfiguration(String setting, dynamic value) {
    if (kDebugMode) {
      print('$_prefix ⚙️  CONFIG: $setting = $value');
    }
  }

  /// Log error events
  static void logError(String error, {String? context}) {
    if (kDebugMode) {
      print('\n$_prefix ❌ ERROR: $error');
      if (context != null) {
        print('$_prefix   Context: $context');
      }
      print('$_prefix   Timestamp: ${DateTime.now().toString().substring(11, 23)}');
    }
  }
}