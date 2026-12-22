import 'package:fitness_tracker_app/core/constants/images.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/constants/variables.dart';
import 'package:fitness_tracker_app/core/services/cache_helper.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/login_screen.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/register_screen.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_button.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_photo.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/widgets/build_continue_with_google.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/setup/presentation/views/setup_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) => AuthenticationCubit(),
      child: Scaffold(
        body: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: constraints.maxHeight * 0.76,
                    child: const BuildPhoto(
                      image: backImage,
                      alignment: Alignment(0, -0.6),
                      scrim: 1,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        screenPadding,
                        constraints.maxHeight * 0.4,
                        screenPadding,
                        MediaQuery.paddingOf(context).bottom + 24),
                    child: _buildActions(context),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Let\'s get started!', style: appTextTheme.headlineLarge),
        const SizedBox(height: 10),
        Text(
          'Embark on a fitness and workout adventure.',
          style: appTextTheme.bodyMedium,
        ),
        const SizedBox(height: 28),
        BuildButton(
          text: 'Sign up',
          onPressed: () {
            navigateTo(context, RegisterScreen());
          },
          isLoading: false,
        ),
        const SizedBox(height: 12),
        BuildButton(
          text: 'Log in',
          isPrimary: false,
          onPressed: () {
            navigateTo(context, LoginScreen());
          },
          isLoading: false,
        ),
        const SizedBox(height: 12),
        BlocConsumer<AuthenticationCubit, AuthenticationStates>(
          listener: (context, state) {
            if (state is AuthenticationLoginWithGoogleSuccessState) {
              uId = state.uId;
              CacheHelper.saveData(key: 'uId', value: state.uId);
              AuthenticationCubit.get(context).getUserData();
              navigateAndFinish(context, const SetupScreen());
            }
          },
          builder: (context, state) {
            return BuildContinueWithGoogle(onPressedGoogle: () {
              HomeCubit.get(context).currentIndex = 0;
              AuthenticationCubit.get(context).signInWithGoogle();
            });
          },
        ),
      ],
    );
  }
}
