import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meditation_app/core/router/widgets/router_widgets.dart';
import 'package:meditation_app/presentation/pages/history/history_page.dart';
import 'package:meditation_app/presentation/pages/home/home_page.dart';
import 'package:meditation_app/presentation/pages/onboarding/onboarding_page.dart';
import 'package:meditation_app/presentation/pages/paywall/paywall_page.dart';
import 'package:meditation_app/presentation/providers/providers.dart';


final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    redirect: (context, state) async {
      final storage = ref.read(localStorageProvider);

      final onboardingDone = await storage.isOnboardingCompleted();
      final isPaid = await storage.isPaid();

      final location = state.uri.path;

      if (!onboardingDone && location != '/onboarding') {
        return '/onboarding';
      }

      if (onboardingDone && !isPaid && location != '/paywall') {
        return '/paywall';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        name: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: '/paywall',
        name: 'paywall',
        builder: (context, state) => const PaywallPage(),
      ),

      /// ОСНОВНОЕ ПРИЛОЖЕНИЕ С BOTTOM NAV
      ShellRoute(
        builder: (context, state, child) {
          return ScaffoldWithNavBar(child: child);
        },
        routes: [
          GoRoute(
            path: '/',
            name: 'home',
            pageBuilder: (context, state) =>
            const NoTransitionPage(child: HomePage()),
          ),
          GoRoute(
            path: '/history',
            name: 'history',
            pageBuilder: (context, state) =>
            const NoTransitionPage(child: HistoryPage()),
          ),
        ],
      ),
    ],
  );
});

