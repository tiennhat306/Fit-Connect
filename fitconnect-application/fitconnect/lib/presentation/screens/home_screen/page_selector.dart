// simple homepage screen

import 'package:flashy_tab_bar2/flashy_tab_bar2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fitconnect/data/data_sources/local_datasouces/secure_storage.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';
import 'package:fitconnect/data/repositories/workout_repository.dart';
import 'package:fitconnect/presentation/blocs/UserBloc/user_bloc.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_bloc.dart';
import 'package:fitconnect/presentation/screens/feed/feed_screen.dart';
import 'package:fitconnect/presentation/screens/friends/friends_screen.dart';
import 'package:fitconnect/presentation/screens/personal_screen/infomation_magager_screen.dart';
import 'package:fitconnect/presentation/screens/workout/programs_screen.dart';
import 'package:fitconnect/presentation/screens/my_workout/my_programs_screen.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:dio/dio.dart';

class PageSelector extends StatefulWidget {
  final int? userId;
  final String? token;

  const PageSelector({super.key, this.userId, this.token});

  @override
  State<PageSelector> createState() => _PageSelectorState();
}

class _PageSelectorState extends State<PageSelector> {
  int selectedIndex = 0;
  String token = '';
  late final WorkoutRepository _workoutRepository;
  late final WorkoutBloc _workoutBloc;

  @override
  void initState() {
    super.initState();
    _invokeNotificationService(1);
    _workoutRepository = WorkoutRepository(WorkoutApi());
    _workoutBloc = WorkoutBloc(_workoutRepository);
  }

  @override
  void dispose() {
    _workoutBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    TextStyle pageIndexStyle = AppTextStyles.body1Semibold
        .copyWith(color: Colors.black87, fontSize: 14);

    final userBloc = BlocProvider.of<UserBloc>(context);

    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: FlashyTabBar(
        selectedIndex: selectedIndex,
        showElevation: true,
        onItemSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          FlashyTabBarItem(
            icon: const Icon(
              Iconsax.home,
              color: Colors.black87,
              size: 24,
            ),
            title: Text(
              'Feed',
              style: pageIndexStyle,
            ),
          ),
          FlashyTabBarItem(
            icon: const Icon(
              Icons.fitness_center,
              color: Colors.black87,
              size: 24,
            ),
            title: Text(
              'Workout',
              style: pageIndexStyle,
            ),
          ),
          FlashyTabBarItem(
            icon: const Icon(
              Icons.bookmark,
              color: Colors.black87,
              size: 24,
            ),
            title: Text(
              'My Program',
              style: pageIndexStyle,
            ),
          ),
          FlashyTabBarItem(
            icon: const Icon(
              Iconsax.user,
              color: Colors.black87,
              size: 24,
            ),
            title: Text(
              'Friends',
              style: pageIndexStyle,
            ),
          ),
          FlashyTabBarItem(
            icon: const Icon(
              Iconsax.personalcard,
              color: Colors.black87,
              size: 24,
            ),
            title: Text(
              'Profile',
              style: pageIndexStyle,
            ),
          ),
        ],
      ),
      body: <Widget>[
        const FeedScreen(),
        BlocProvider.value(
          value: _workoutBloc,
          child: const ProgramsScreen(),
        ),
        const MyProgramsScreen(),
        const FriendsScreen(),
        const InformationManagerScreen(),
      ][selectedIndex],
    );
  }

  void _invokeNotificationService(int id) async {
    token = await SecureStorage.getToken();
  }
}
