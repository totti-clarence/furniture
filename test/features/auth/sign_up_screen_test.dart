import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:furniture/features/auth/sign_up_screen.dart';
import 'package:furniture/core/widgets/app_widgets.dart';

import '../../helpers/test_app.dart';

void main() {
  testWidgets('affiche tous les éléments de base', (tester) async {
    await pumpApp(tester, const SignUpScreen());

    expect(find.text('Create Account'), findsOneWidget);
    expect(find.textContaining('Fill your information'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
    expect(find.text('Terms & Condition'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });

  testWidgets('validation vide affiche les 3 erreurs', (tester) async {
    await pumpApp(tester, const SignUpScreen());

    await tapPrimaryButton(tester, 'Sign Up');

    expect(find.text('Nom requis'), findsOneWidget);
    expect(find.text('Email invalide'), findsOneWidget);
    expect(find.text('6 caractères minimum'), findsOneWidget);
  });

  testWidgets('email sans @ est refusé', (tester) async {
    await pumpApp(tester, const SignUpScreen());

    await tester.enterText(find.byType(TextFormField).at(1), 'not-an-email');
    await tapPrimaryButton(tester, 'Sign Up');

    expect(find.text('Email invalide'), findsOneWidget);
  });

  testWidgets('case Terms est cochée par défaut et se toggle', (tester) async {
    await pumpApp(tester, const SignUpScreen());

    final checkbox = find.byType(Checkbox);
    expect(tester.widget<Checkbox>(checkbox).value, true);

    await tester.tap(checkbox);
    await tester.pumpAndSettle();

    expect(tester.widget<Checkbox>(checkbox).value, false);
  });

  testWidgets('snackbar si Terms non acceptés', (tester) async {
    await pumpApp(tester, const SignUpScreen());

    await tester.tap(find.byType(Checkbox));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(PrimaryButton, 'Sign Up'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('Veuillez accepter les conditions.'), findsOneWidget);
  });

  testWidgets('formulaire valide navigue vers /home', (tester) async {
    await pumpApp(tester, const SignUpScreen());

    await tester.enterText(find.byType(TextFormField).at(0), 'John Doe');
    await tester.enterText(find.byType(TextFormField).at(1), 'john@test.com');
    await tester.enterText(find.byType(TextFormField).at(2), 'password123');

    await tester.tap(find.widgetWithText(PrimaryButton, 'Sign Up'));
    // pump pour déclencher le Future.delayed(500ms) dans _signUp
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('MOCK_HOME'), findsOneWidget);
  });

  testWidgets("lien 'Sign In' navigue vers /sign-in", (tester) async {
    await pumpApp(tester, const SignUpScreen());

    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('MOCK_SIGN_IN'), findsOneWidget);
  });
}