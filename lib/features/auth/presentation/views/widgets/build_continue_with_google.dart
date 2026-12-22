import 'package:fitness_tracker_app/core/constants/images.dart';
import 'package:fitness_tracker_app/core/shared_widgets/build_button.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BuildContinueWithGoogle extends StatelessWidget {
  final void Function() onPressedGoogle;

  const BuildContinueWithGoogle({super.key, required this.onPressedGoogle});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationStates>(
      listener: (context, state) {},
      builder: (context, state) {
        return BuildButton(
          text: 'Continue with Google',
          isPrimary: false,
          isLoading: state is AuthenticationLoginWithGoogleLoadingState,
          leading: Image.asset(
            googleImage,
            width: 22,
            height: 22,
            cacheWidth: 88,
            excludeFromSemantics: true,
          ),
          onPressed: onPressedGoogle,
        );
      },
    );
  }
}
