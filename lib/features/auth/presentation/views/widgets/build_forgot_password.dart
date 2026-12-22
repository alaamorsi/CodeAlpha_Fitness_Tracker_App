import 'package:fitness_tracker_app/features/auth/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Sends a password reset link to the email typed in the login form.
class BuildForgotPassword extends StatelessWidget {
  final TextEditingController emailController;

  const BuildForgotPassword({super.key, required this.emailController});

  static final RegExp _emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _sendLink(BuildContext context) {
    FocusScope.of(context).unfocus();
    final String email = emailController.text.trim();
    if (!_emailPattern.hasMatch(email)) {
      _showMessage(context,
          'Enter your email above, then tap "Forgot password?" again.');
      return;
    }
    AuthenticationCubit.get(context).sendPasswordResetEmail(email);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationStates>(
      listener: (context, state) {
        if (state is AuthenticationSendResetPasswordSuccessState) {
          // Does not say whether the account exists, to keep emails private.
          _showMessage(context,
              'If this email has an account, a reset link is on its way. Check your spam folder too.');
        } else if (state is AuthenticationSendResetPasswordErrorState) {
          _showMessage(context,
              'The reset link could not be sent. Check your email and connection, then try again.');
        }
      },
      builder: (context, state) {
        final bool isSending =
            state is AuthenticationSendResetPasswordLoadingState;
        return BuildTextButton(
          text: isSending ? 'Sending link...' : 'Forgot password?',
          onPressedText: isSending ? null : () => _sendLink(context),
        );
      },
    );
  }
}
