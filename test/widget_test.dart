// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'package:kalis/main.dart';
import 'package:kalis/core/router/app_router.dart';
import 'package:kalis/providers/core_providers.dart';
import 'package:kalis/screens/language_selection_screen.dart';
import 'package:kalis/screens/onboarding/onboarding_screen.dart';

void main() {
  testWidgets('KalisApp builds inside a ProviderScope', (
    WidgetTester tester,
  ) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) =>
              const Scaffold(body: Text('Kalis test route')),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [routerProvider.overrideWithValue(router)],
        child: const KalisApp(),
      ),
    );

    expect(find.text('Kalis test route'), findsOneWidget);
    expect(tester.widget<MaterialApp>(find.byType(MaterialApp)).title, 'Kalis');
  });

  testWidgets('first launch reaches onboarding after language selection', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final container = ProviderContainer(
      overrides: [
        authStateProvider.overrideWith((ref) => Stream.value(null)),
        onboardingSeenProvider.overrideWith((ref) async => false),
        appLocaleProvider.overrideWith(_TestAppLocaleNotifier.new),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(container: container, child: const KalisApp()),
    );
    await tester.pumpAndSettle();

    final router = container.read(routerProvider);
    expect(container.read(authStateProvider).hasValue, isTrue);
    expect(container.read(onboardingSeenProvider).hasValue, isTrue);
    expect(container.read(appLocaleProvider).hasValue, isTrue);
    expect(tester.takeException(), isNull);
    expect(
      find.byType(LanguageSelectionScreen),
      findsOneWidget,
      reason: 'Active route: ${router.routeInformationProvider.value.uri.path}',
    );

    await tester.tap(find.text('Français'));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
  });
}

class _TestAppLocaleNotifier extends AppLocaleNotifier {
  @override
  Future<Locale?> build() async => null;

  @override
  Future<void> setLocale(Locale locale) async {
    state = AsyncData(locale);
  }
}
