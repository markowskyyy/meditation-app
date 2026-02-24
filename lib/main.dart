import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/core/router/app_router.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:apphud/apphud.dart';
import 'package:meditation_app/presentation/pages/breathing_exercise/breathing_exercise_screen.dart';

void main() async {

  await dotenv.load(fileName: '.env');

  await Apphud.start(
    apiKey: dotenv.env['APPHUD_API_KEY']!,
  );

  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);

    // return MaterialApp.router(
    //   title: 'Meditation app',
    //   theme: ThemeData(
    //     colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
    //     useMaterial3: true,
    //   ),
    //   routerConfig: router,
    // );

    return MaterialApp(
      title: 'Meditation app',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: BreathingExerciseScreen(),
    );

  }
}
