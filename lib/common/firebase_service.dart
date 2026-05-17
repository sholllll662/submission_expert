import 'dart:async';
import 'dart:ui';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

class FirebaseService {
  FirebaseService._();

  static final FirebaseService instance = FirebaseService._();

  FirebaseAnalytics? _analytics;
  FirebaseAnalyticsObserver? _observer;
  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;
  FirebaseAnalyticsObserver? get observer => _observer;

  Future<void> initialize() async {
    try {
      await Firebase.initializeApp();
      _analytics = FirebaseAnalytics.instance;
      _observer = FirebaseAnalyticsObserver(analytics: _analytics!);
      await _analytics!.setAnalyticsCollectionEnabled(true);

      FlutterError.onError = (details) {
        FlutterError.presentError(details);
        FirebaseCrashlytics.instance.recordFlutterFatalError(details);
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
        return true;
      };

      _isInitialized = true;
    } catch (error, stackTrace) {
      debugPrint('Firebase initialization skipped: $error');
      debugPrintStack(stackTrace: stackTrace);
      _isInitialized = false;
    }
  }

  Future<void> logSearch({
    required String query,
    required String category,
  }) async {
    if (!_isInitialized || _analytics == null) return;

    await _analytics!.logSearch(
      searchTerm: query,
      parameters: {'category': category},
    );
  }

  Future<void> logScreenView({
    required String screenName,
    String? screenClass,
  }) async {
    if (!_isInitialized || _analytics == null) return;

    await _analytics!.logScreenView(
      screenName: screenName,
      screenClass: screenClass,
    );
  }

  Future<void> recordNonFatal(
    dynamic exception,
    StackTrace stackTrace, {
    String? reason,
  }) async {
    if (!_isInitialized) return;

    await FirebaseCrashlytics.instance.recordError(
      exception,
      stackTrace,
      reason: reason,
    );
  }

  Future<void> sendTestCrash() async {
    if (!_isInitialized) return;
    FirebaseCrashlytics.instance.crash();
  }
}
