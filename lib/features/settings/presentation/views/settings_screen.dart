import 'package:fitness_tracker_app/core/constants/colors.dart';
import 'package:fitness_tracker_app/core/constants/theme.dart';
import 'package:fitness_tracker_app/core/shared_function/navigation.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/auth/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/auth/presentation/views/start_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthenticationCubit, AuthenticationStates>(
      listener: (context, state) {
        if (state is AuthenticationLogOutSuccessState) {
          if (context.mounted) {
            navigateAndFinish(context, const StartScreen());
          }
        }
      },
      builder: (context, state) {
        AuthenticationCubit authenticationCubit =
            AuthenticationCubit.get(context);
        return ListView(
          padding:
              const EdgeInsets.fromLTRB(screenPadding, 12, screenPadding, 28),
          children: [
            Text('Account', style: appTextTheme.titleLarge),
            const SizedBox(height: 14),
            Material(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(cardRadius),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                minTileHeight: 68,
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                leading: const Icon(Icons.logout_rounded, color: dangerColor),
                title: Text(
                  'Log out',
                  style: appTextTheme.titleMedium!.copyWith(color: dangerColor),
                ),
                trailing: state is AuthenticationLogOutLoadingState
                    ? const SizedBox.square(
                        dimension: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : null,
                onTap: () {
                  authenticationCubit.logOut();
                },
              ),
            ),
          ],
        );
      },
    );
  }
}
