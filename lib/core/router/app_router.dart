import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kalis/screens/records/records_screen.dart';
import 'package:kalis/screens/settings/settings_screen.dart';
import 'package:kalis/screens/onboarding/onboarding_screen.dart';
import 'package:kalis/screens/language_selection_screen.dart';
import 'package:kalis/screens/figures/archived_figures_screen.dart';
import '../../providers/core_providers.dart';
import '../../screens/today/today_screen.dart';
import '../../screens/figures/figures_screen.dart';
import '../../screens/places/places_screen.dart';
import '../../screens/planning/planning_screen.dart';
import '../../screens/main/main_screen.dart';
import '../../screens/renfos/renfos_screen.dart';

// Provider du router
final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const _StartupScreen()),
      GoRoute(
        path: '/language',
        builder: (context, state) => const LanguageSelectionScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MainScreen(child: child);
        },
        routes: [
          GoRoute(
            path: '/figures',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: FiguresScreen()),
          ),
          GoRoute(
            path: '/places',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: PlacesScreen()),
          ),
          GoRoute(
            path: '/renfos',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: RenfosScreen()),
          ),
          GoRoute(
            path: '/today',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: TodayScreen()),
          ),
          GoRoute(
            path: '/planning',
            pageBuilder: (context, state) =>
                const NoTransitionPage(child: PlanningScreen()),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: '/archived-figures',
            builder: (context, state) => const ArchivedFiguresScreen(),
          ),
          GoRoute(
            path: '/records',
            builder: (context, state) => const RecordsScreen(),
          ),
        ],
      ),
    ],
  );

  ref.onDispose(router.dispose);
  return router;
});

class _StartupScreen extends ConsumerStatefulWidget {
  const _StartupScreen();

  @override
  ConsumerState<_StartupScreen> createState() => _StartupScreenState();
}

class _StartupScreenState extends ConsumerState<_StartupScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _resolveDestination());
  }

  Future<void> _resolveDestination() async {
    await ref.read(authStateProvider.future);
    final locale = await ref.read(appLocaleProvider.future);
    final seen = await ref.read(onboardingSeenProvider.future);
    if (!mounted) return;

    context.go(
      locale == null
          ? '/language'
          : seen
          ? '/today'
          : '/onboarding',
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
