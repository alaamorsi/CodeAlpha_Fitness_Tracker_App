import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_function/validators.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/login_screen.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/register_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('email rule', () {
    for (final String? bad in [
      null,
      '',
      '  ',
      'alaa',
      'alaa morsy long text',
      'alaa@mail',
      '@mail.com',
      'a b@mail.com',
      'a@b@mail.com'
    ]) {
      expect(validateEmail(bad), isNotNull, reason: '$bad');
    }
    for (final String good in [
      'name@example.com',
      ' name@example.com ',
      'first.last+tag@mail.co.uk'
    ]) {
      expect(validateEmail(good), isNull, reason: good);
    }
  });

  test('password rule', () {
    for (final String? bad in [null, '', '12345']) {
      expect(validatePassword(bad), isNotNull, reason: '$bad');
    }
    expect(validatePassword('123456'), isNull);
    expect(validatePassword('with space'), isNull);
  });

  final Map<String, (Widget Function(), String)> forms = {
    'login': (() => LoginScreen(), 'Log in'),
    'register': (() => RegisterScreen(), 'Sign up'),
  };
  forms.forEach((name, form) {
    // Firebase is not started, so sending anything would fail these tests.
    testWidgets('$name stops bad input on a small phone with large text',
        (tester) async {
      tester.view.physicalSize = const Size(360, 740);
      tester.view.devicePixelRatio = 1.0;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester
          .pumpWidget(MaterialApp(theme: buildAppTheme(), home: form.$1()));
      final Finder submit = find.widgetWithText(TextButton, form.$2).first;

      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pump();
      expect(find.text('Enter your email'), findsOneWidget);
      expect(find.text('Enter your password'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField).first, 'alaa');
      await tester.enterText(find.byType(TextFormField).last, '12345');
      await tester.ensureVisible(submit);
      await tester.tap(submit);
      await tester.pump();
      expect(find.textContaining('Enter a valid email'), findsOneWidget);
      expect(find.text('Use at least 6 characters'), findsOneWidget);
      expect(find.byType(CircularProgressIndicator), findsNothing);

      await tester.enterText(
          find.byType(TextFormField).first, 'name@example.com ');
      await tester.enterText(find.byType(TextFormField).last, '123456');
      expect(tester.state<FormState>(find.byType(Form)).validate(), isTrue);
    });
  });
}
