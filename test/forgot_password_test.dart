import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/login_screen.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_forgot_password.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

/// Records the emails instead of contacting Firebase.
class FakeAuthenticationCubit extends AuthenticationCubit {
  final List<String> sentTo = [];

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    sentTo.add(email);
    emit(AuthenticationSendResetPasswordLoadingState());
  }

  void finish(AuthenticationStates state) => emit(state);
}

void main() {
  late FakeAuthenticationCubit cubit;
  late TextEditingController email;

  Future<void> pumpButton(WidgetTester tester, String text) async {
    cubit = FakeAuthenticationCubit();
    email = TextEditingController(text: text);
    addTearDown(cubit.close);
    addTearDown(email.dispose);
    await tester.pumpWidget(MaterialApp(
      theme: buildAppTheme(),
      home: BlocProvider<AuthenticationCubit>.value(
        value: cubit,
        child: Scaffold(body: BuildForgotPassword(emailController: email)),
      ),
    ));
  }

  for (final String text in ['', '   ', 'alaa', 'alaa@mail', '@mail.com']) {
    testWidgets('asks for an email when the field has "$text"', (tester) async {
      await pumpButton(tester, text);
      await tester.tap(find.text('Forgot password?'));
      await tester.pump();
      expect(find.textContaining('Enter your email above'), findsOneWidget);
      expect(cubit.sentTo, isEmpty);
    });
  }

  testWidgets('sends once to the trimmed email, then confirms', (tester) async {
    await pumpButton(tester, ' someone@example.com ');
    await tester.tap(find.text('Forgot password?'));
    await tester.pump();
    await tester.tap(find.text('Sending link...'));
    await tester.pump();
    expect(cubit.sentTo, ['someone@example.com']);

    cubit.finish(AuthenticationSendResetPasswordSuccessState());
    await tester.pumpAndSettle();
    expect(find.textContaining('a reset link is on its way'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
  });

  testWidgets('says so when sending fails and allows another try',
      (tester) async {
    await pumpButton(tester, 'someone@example.com');
    await tester.tap(find.text('Forgot password?'));
    cubit.finish(AuthenticationSendResetPasswordErrorState());
    await tester.pumpAndSettle();
    expect(find.textContaining('could not be sent'), findsOneWidget);
    await tester.tap(find.text('Forgot password?'));
    expect(cubit.sentTo, hasLength(2));
  });

  // Firebase is not started here, so the real cubit must report a failure.
  testWidgets('login screen uses the email typed in its own field',
      (tester) async {
    await tester.pumpWidget(
        MaterialApp(theme: buildAppTheme(), home: LoginScreen()));
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Enter your email above'), findsOneWidget);
    await tester.enterText(
        find.byType(TextFormField).first, 'someone@example.com');
    await tester.tap(find.text('Forgot password?'));
    await tester.pumpAndSettle();
    expect(find.textContaining('could not be sent'), findsOneWidget);
  });
}
