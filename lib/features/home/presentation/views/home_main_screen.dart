import 'package:fitness_tracker_app/features/home/presentation/view_models/cubit.dart';
import 'package:fitness_tracker_app/features/home/presentation/view_models/states.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_bottom_nav.dart';
import 'package:fitness_tracker_app/features/home/presentation/views/widgets/build_home_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeMainScreen extends StatelessWidget {
  const HomeMainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<HomeCubit, HomeStates>(
      listener: (context, state) {},
      builder: (context, state) {
        final HomeCubit homeCubit = HomeCubit.get(context);
        return Scaffold(
          appBar: BuildHomeAppBar(
            title: homeCubit.titlesList[homeCubit.currentIndex],
          ),
          body: homeCubit.screensList[homeCubit.currentIndex],
          bottomNavigationBar: BuildBottomNav(
            selectedIndex: homeCubit.currentIndex,
            onTabChange: (int index) {
              homeCubit.changeBottomNav(index, context);
            },
            tabs: const [
              BottomNavTab(icon: Icons.home_rounded, text: 'Home'),
              BottomNavTab(icon: Icons.bar_chart_rounded, text: 'Report'),
              BottomNavTab(icon: Icons.settings_rounded, text: 'Settings'),
            ],
          ),
        );
      },
    );
  }
}
