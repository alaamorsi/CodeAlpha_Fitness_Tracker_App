import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/constants/variables.dart';
import 'package:fitness_tracker_app/core/services/cache_helper.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/start_screen.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_auth_app_bar.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_auth_header.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_button.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_continue_with_google.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_or_divider.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_text_button.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_text_form_field.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AuthenticationCubit(),
      child: BlocConsumer<AuthenticationCubit, AuthenticationStates>(
        listener: (context, state) {
          AuthenticationCubit authenticationCubit =
              AuthenticationCubit.get(context);
          if (state is AuthenticationLoginSuccessState) {
            CacheHelper.saveData(key: 'uId', value: state.uId)
                .then((value) async {
              uId = state.uId;
              await authenticationCubit.getUserData();
              if (context.mounted) {
                navigateAndFinish(context, const SetupScreen());
              }
              return;
            }).catchError((error) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text('Login failed!'),
                  duration: Duration(seconds: 2),
                ));
              }
              return;
            });
          } else if (state is AuthenticationLoginEmailNotVerifiedErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
              content: Text('Please, verify your email!'),
              duration: Duration(seconds: 2),
            ));

            return;
          } else if (state is AuthenticationLoginErrorState) {
            if (state.error.contains('incorrect')) {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Email or password incorrect!'),
                duration: Duration(seconds: 2),
              ));
              return;
            } else {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text('Something went wrong!'),
                duration: Duration(seconds: 2),
              ));
              return;
            }
          } else if (state is AuthenticationLoginWithGoogleSuccessState) {
            uId = state.uId;
            CacheHelper.saveData(key: 'uId', value: state.uId);
            authenticationCubit.getUserData();
            navigateAndFinish(context, const SetupScreen());
          }
        },
        builder: (context, state) {
          AuthenticationCubit authenticationCubit =
              AuthenticationCubit.get(context);
          return Scaffold(
            appBar: BuildAuthAppBar(onPressedBackArrow: () {
              navigateAndFinish(context, const StartScreen());
            }),
            body: SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                    screenPadding, 12, screenPadding, 28),
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const BuildAuthHeader(
                        title: 'Welcome back',
                        subtitle:
                            'Sign in to access your workouts and track your progress.',
                      ),
                      const SizedBox(height: 32),
                      BuildTextFormField(
                        controller: emailController,
                        label: 'Email',
                        isPassword: false,
                        prefixIcon: Icons.email_outlined,
                        suffixOnPressed: () {},
                        suffixIcon: null,
                        onValidate: (String? value) {
                          if (value!.isEmpty) {
                            return 'Can\'t be empty !';
                          }
                          if (!value.contains('@') &&
                              !value.contains('.') &&
                              value.length < 10) {
                            return 'Invalid email !';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      BuildTextFormField(
                          controller: passwordController,
                          label: 'Password',
                          isPassword: true,
                          prefixIcon: Icons.lock_outline,
                          suffixIcon: Icons.visibility_off_outlined,
                          onValidate: (String? value) {
                            if (value!.isEmpty) {
                              return 'Can\'t be empty !';
                            }
                            if (!value.contains(RegExp(r'^.{6,}$'))) {
                              return 'Must contain at least 6 characters !';
                            }
                            return null;
                          },
                          suffixOnPressed: () {}),
                      const SizedBox(height: 4),
                      Align(
                        alignment: Alignment.centerRight,
                        child: BuildTextButton(
                          text: 'Forgot password?',
                          onPressedText: () {},
                        ),
                      ),
                      const SizedBox(height: 12),
                      BuildButton(
                        onPressed: () {
                          if (formKey.currentState!.validate()) {
                            authenticationCubit.userLogin(
                                email: emailController.text,
                                password: passwordController.text);
                          }
                        },
                        isLoading: state is AuthenticationLoginLoadingState,
                        text: 'Log in',
                      ),
                      const SizedBox(height: 24),
                      const BuildOrDivider(),
                      const SizedBox(height: 24),
                      BuildContinueWithGoogle(onPressedGoogle: () {
                        HomeCubit.get(context).currentIndex = 0;
                        AuthenticationCubit.get(context).signInWithGoogle();
                      }),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
