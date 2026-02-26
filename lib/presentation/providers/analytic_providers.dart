//Аналитика

// Проверка ATT
import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/core/analytics/analytics_hub.dart';
import 'package:meditation_app/core/analytics/appmetrica_analytics_service.dart';
import 'package:meditation_app/core/analytics/appsflyer_analytics_service.dart';
import 'package:meditation_app/core/analytics/firebase_analytics_service.dart';

final canTrackProvider = Provider<bool>((ref) {
  throw UnimplementedError();
});

// SDK apps flyer
final appsFlyerSdkProvider = Provider<AppsflyerSdk>((ref) {
  throw UnimplementedError('appsFlyerSdkProvider must be overridden in main');
});

// Провайдер для обращение ко все инструментам аналитики
final analyticsHubProvider = Provider<AnalyticsHub>((ref) {
  final appsflyer = ref.watch(appsFlyerSdkProvider);
  final canTrack = ref.watch(canTrackProvider);
  final firebase  = FirebaseAnalytics.instance;

  return AnalyticsHub([
    FirebaseAnalyticsService(
        canTrack: canTrack,
        analytics: firebase
    ),
    AppsFlyerAnalyticsService(
      canTrack: canTrack,
      appsflyerSdk: appsflyer,
    ),
    AppMetricaAnalyticsService(
      canTrack: canTrack,
    ),
  ]);
});
