import 'package:btth1/app/app.dart';
import 'package:btth1/app/injection/injection_container.dart';
import 'package:btth1/features/splash/presentation/pages/splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _openLoginScreen(WidgetTester tester) async {
  await tester.pumpWidget(const JobspotApp());
  await tester.pump(SplashScreen.loadDuration);
  await tester.pumpAndSettle();
  await tester.tap(find.byIcon(Icons.arrow_forward));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('App flow reaches login screen', (WidgetTester tester) async {
    await _openLoginScreen(tester);

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('LOGIN'), findsOneWidget);
    expect(find.textContaining('Sign up'), findsOneWidget);
  });

  testWidgets('Password visibility toggles on login', (
    WidgetTester tester,
  ) async {
    await _openLoginScreen(tester);

    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    await tester.tap(find.byIcon(Icons.visibility_off_outlined));
    await tester.pump();

    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
  });

  testWidgets('Sign up link opens sign up screen', (WidgetTester tester) async {
    await _openLoginScreen(tester);

    await tester.tap(find.byKey(const Key('sign_up_link')));
    await tester.pumpAndSettle();

    expect(find.text('Create an Account'), findsOneWidget);
    expect(find.text('SIGN UP'), findsOneWidget);
    expect(find.text('SIGN UP WITH GOOGLE'), findsOneWidget);
    expect(find.textContaining('Sign in'), findsOneWidget);
  });

  testWidgets('Reset password opens check email screen', (
    WidgetTester tester,
  ) async {
    await _openLoginScreen(tester);

    await tester.tap(find.text('Forgot Password ?'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('RESET PASSWORD'));
    await tester.pumpAndSettle();

    expect(find.text('Check Your Email'), findsOneWidget);
    expect(find.textContaining('brandonelouis@gmail.com'), findsOneWidget);
    expect(find.text('OPEN YOUR EMAIL'), findsOneWidget);
  });

  testWidgets('Open email navigates to success screen', (
    WidgetTester tester,
  ) async {
    await _openLoginScreen(tester);

    await tester.tap(find.text('Forgot Password ?'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('RESET PASSWORD'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('OPEN YOUR EMAIL'));
    await tester.pumpAndSettle();

    expect(find.text('Successfully'), findsOneWidget);
    expect(find.text('CONTINUE'), findsOneWidget);
  });

  testWidgets('Forgot password opens from login', (WidgetTester tester) async {
    await _openLoginScreen(tester);

    await tester.tap(find.text('Forgot Password ?'));
    await tester.pumpAndSettle();

    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text('RESET PASSWORD'), findsOneWidget);
    expect(find.text('BACK TO LOGIN'), findsOneWidget);
  });

  testWidgets('Sign in link returns to login', (WidgetTester tester) async {
    await _openLoginScreen(tester);

    await tester.tap(find.byKey(const Key('sign_up_link')));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.byKey(const Key('sign_in_link')));
    await tester.tap(find.byKey(const Key('sign_in_link')));
    await tester.pumpAndSettle();

    expect(find.text('Welcome Back'), findsOneWidget);
  });
}
