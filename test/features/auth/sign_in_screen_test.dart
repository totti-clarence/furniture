import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:furniture/features/auth/sign_in_screen.dart';
import 'package:furniture/core/widgets/app_widgets.dart';

import '../../helpers/test_app.dart';

void main() {
  testWidgets('affiche tous les éléments de base', (tester) async {
    await pumpApp(tester, const SignInScreen());

    expect(find.text('Sign In'), findsNWidgets(2)); // titre + bouton
    expect(find.textContaining('Hi! Welcome back'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });

  testWidgets('validation vide affiche les erreurs', (tester) async {
    await pumpApp(tester, const SignInScreen());

    await tapPrimaryButton(tester, 'Sign In');

    expect(find.text('Email invalide'), findsOneWidget);
    expect(find.text('Mot de passe requis'), findsOneWidget);
  });

  testWidgets('email sans @ est refusé', (tester) async {
    await pumpApp(tester, const SignInScreen());

    await tester.enterText(find.byType(TextFormField).at(0), 'bad-email');
    await tapPrimaryButton(tester, 'Sign In');

    expect(find.text('Email invalide'), findsOneWidget);
  });

  testWidgets('formulaire valide navigue vers /home', (tester) async {
    await pumpApp(tester, const SignInScreen());

    await tester.enterText(find.byType(TextFormField).at(0), 'john@test.com');
    await tester.enterText(find.byType(TextFormField).at(1), 'password123');

    await tester.tap(find.widgetWithText(PrimaryButton, 'Sign In'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();

    expect(find.text('MOCK_HOME'), findsOneWidget);
  });

  testWidgets("lien 'Sign Up' navigue vers /sign-up", (tester) async {
    await pumpApp(tester, const SignInScreen());

    await tester.tap(find.text('Sign Up'));
    await tester.pumpAndSettle();

    expect(find.text('MOCK_SIGN_UP'), findsOneWidget);
  });
}