import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitconnect/env/config.dart';
import 'package:fitconnect/presentation/blocs/AuthBloc/auth_bloc.dart';
import 'package:fitconnect/presentation/blocs/UserBloc/user_bloc.dart';
import 'package:fitconnect/presentation/blocs/workout/workout_bloc.dart';
import 'package:fitconnect/data/repositories/workout_repository.dart';
import 'package:fitconnect/data/data_sources/remote_datasources/workout_api.dart';
import 'package:fitconnect/presentation/module_provider/init_injections.dart';
import 'package:fitconnect/presentation/splash_art.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:fitconnect/presentation/helper_widgets/back_button.dart';
import 'package:provider/provider.dart';
import 'package:dio/dio.dart';
import 'package:fitconnect/presentation/screens/account_screen/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const String env = String.fromEnvironment('env', defaultValue: 'dev');
  final config = await ConfigLoader.load(env);

  ConfigManager().init(config);
  await initInjections();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final workoutRepository = WorkoutRepository(WorkoutApi());

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<AuthorizationBloc>()),
        BlocProvider(create: (_) => sl<UserBloc>()),
        BlocProvider(create: (_) => WorkoutBloc(workoutRepository)),
      ],
      child: MaterialApp(
        routes: {
          '/home': (context) => const BackButtonCustom(),
          '/login': (context) => LoginScreen(),
        },
        debugShowMaterialGrid: false,
        debugShowCheckedModeBanner: false,
        title: 'FitConnect',
        theme: lightTheme,
        home: const MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      // Thiết lập màu nền trắng cho màn hình chính
      backgroundColor: Colors.white,
      body: WelcomePage(),
    );
  }
}
