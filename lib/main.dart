import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/app_initializers.dart';
import 'package:meditation_app/core/router/app_router.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:apphud/apphud.dart';
import 'package:meditation_app/presentation/pages/breathing_exercise/breathing_exercise_screen.dart';

import 'presentation/providers/analytic_providers.dart';

void main() async {

  await Apphud.start(
    apiKey: dotenv.env['APPHUD_API_KEY']!,
  );

  await loadEnv();
  await initFirebase();

  await initAds();

  final canTrack = await initTracking();
  final appsFlyerSdk = await initAppsFlyer();

  await initAppHud(appsFlyerSdk);
  await initAppMetrica();

  runApp(
    ProviderScope(
      overrides: [
        canTrackProvider.overrideWithValue(canTrack),
        appsFlyerSdkProvider.overrideWithValue(appsFlyerSdk),
      ],
      child: const MyApp()
    )
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Meditation app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      routerConfig: router,
    );

  }
}
