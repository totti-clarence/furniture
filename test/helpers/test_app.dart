import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:furniture/core/theme/app_colors.dart';
import 'package:furniture/core/widgets/app_widgets.dart';

/// Construit une mini-app avec un GoRouter de test.
/// Les routes /sign-in, /sign-up et /home rendent des marqueurs
/// reconnaissables (MOCK_SIGN_IN, etc.) pour vérifier la navigation.
Widget buildTestApp({required Widget home}) {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (_, __) => home),
      GoRoute(
        path: '/sign-in',
        builder: (_, __) => const Scaffold(
          body: Center(child: Text('MOCK_SIGN_IN')),
        ),
      ),
      GoRoute(
        path: '/sign-up',
        builder: (_, __) => const Scaffold(
          body: Center(child: Text('MOCK_SIGN_UP')),
        ),
      ),
      GoRoute(
        path: '/home',
        builder: (_, __) => const Scaffold(
          body: Center(child: Text('MOCK_HOME')),
        ),
      ),
    ],
  );

  return MaterialApp.router(
    debugShowCheckedModeBanner: false,
    routerConfig: router,
    theme: ThemeData(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
      useMaterial3: true,
    ),
  );
}

/// Monte l'app avec un écran large (1080×2400) pour que les formulaires
/// longs (SignUpScreen) tiennent sans scroll.
Future<void> pumpApp(WidgetTester tester, Widget home) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(buildTestApp(home: home));
  await tester.pumpAndSettle();
}

/// Tape le PrimaryButton qui contient le libellé donné.
Future<void> tapPrimaryButton(WidgetTester tester, String label) async {
  final finder = find.widgetWithText(PrimaryButton, label);
  expect(finder, findsOneWidget,
      reason: 'Aucun PrimaryButton avec le label "$label" trouvé');
  await tester.tap(finder);
  await tester.pumpAndSettle();
}