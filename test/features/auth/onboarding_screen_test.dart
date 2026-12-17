import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:furniture/features/auth/onboarding_screen.dart';
import 'package:furniture/core/widgets/app_widgets.dart';

import '../../helpers/test_app.dart';

void main() {
  testWidgets('Page 0 : titre, CTA, lien Sign In', (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpApp(tester, const OnboardingScreen());

      expect(find.textContaining('Elevates Your Home'), findsOneWidget);
      expect(find.text("Let's Get Started"), findsOneWidget);
      expect(find.text('Already have an account? '), findsOneWidget);
      expect(find.text('Sign In'), findsOneWidget);
    });
  });

  testWidgets("Page 0 : Sign In navigue vers /sign-in", (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpApp(tester, const OnboardingScreen());

      await tester.tap(find.text('Sign In'));
      await tester.pumpAndSettle();

      expect(find.text('MOCK_SIGN_IN'), findsOneWidget);
    });
  });

  testWidgets("Page 0 : Let's Get Started navigue vers /sign-up", (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpApp(tester, const OnboardingScreen());

      await tester.tap(find.widgetWithText(PrimaryButton, "Let's Get Started"));
      await tester.pumpAndSettle();

      expect(find.text('MOCK_SIGN_UP'), findsOneWidget);
    });
  });

  testWidgets('Swipe vers les 3 écrans de présentation', (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpApp(tester, const OnboardingScreen());

      // Page 1 : Seamless Shopping Experience
      await tester.drag(find.byType(PageView), const Offset(-400, 0));
      await tester.pumpAndSettle();
      expect(find.text('Seamless Shopping\nExperience'), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);

      // Page 2 : Swift and Reliable Delivery
      await tester.drag(find.byType(PageView), const Offset(-400, 0));
      await tester.pumpAndSettle();
      expect(find.text('Swift and Reliable\nDelivery'), findsOneWidget);

      // Page 3 : Wishlist
      await tester.drag(find.byType(PageView), const Offset(-400, 0));
      await tester.pumpAndSettle();
      expect(find.text("Wishlist: Where Your\nHome's Dreams Begin"), findsOneWidget);
    });
  });

  testWidgets('Boutons fléchés Next / Previous entre pages 1, 2, 3', (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpApp(tester, const OnboardingScreen());

      // Aller page 1
      await tester.drag(find.byType(PageView), const Offset(-400, 0));
      await tester.pumpAndSettle();
      expect(find.text('Seamless Shopping\nExperience'), findsOneWidget);

      // Next -> page 2
      await tester.tap(find.byIcon(Icons.arrow_forward));
      await tester.pumpAndSettle();
      expect(find.text('Swift and Reliable\nDelivery'), findsOneWidget);

      // Previous -> page 1
      await tester.tap(find.byIcon(Icons.arrow_back));
      await tester.pumpAndSettle();
      expect(find.text('Seamless Shopping\nExperience'), findsOneWidget);
    });
  });

  testWidgets('Skip envoie vers /sign-up', (tester) async {
    await mockNetworkImagesFor(() async {
      await pumpApp(tester, const OnboardingScreen());

      await tester.drag(find.byType(PageView), const Offset(-400, 0));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      expect(find.text('MOCK_SIGN_UP'), findsOneWidget);
    });
  });
}