// import necessary packages, remember bloc also
import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitconnect/presentation/blocs/AuthBloc/auth_events.dart';
import 'package:fitconnect/presentation/blocs/AuthBloc/auth_state.dart';
import 'package:fitconnect/presentation/blocs/UserBloc/user_bloc.dart';
import 'package:fitconnect/presentation/blocs/UserBloc/user_events.dart';
import 'package:fitconnect/presentation/blocs/bloc_package.dart';
import 'package:fitconnect/presentation/helper_widgets/custom_popup.dart';
import 'package:fitconnect/presentation/screens/asset_links.dart';
import 'package:fitconnect/presentation/screens/device_specifications.dart';
import 'package:fitconnect/presentation/helper_widgets/button_custom.dart';
import 'package:fitconnect/presentation/helper_widgets/checkbox_custom.dart';
import 'package:fitconnect/presentation/helper_widgets/divider_custom.dart';
import 'package:fitconnect/presentation/helper_widgets/hero_image.dart';
import 'package:fitconnect/presentation/helper_widgets/icon_custom.dart';
import 'package:fitconnect/presentation/helper_widgets/text_input_custom.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fitconnect/presentation/screens/account_screen/register_screen.dart';

class LoginScreen extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final ValueNotifier<bool> _rememberMeNotifier = ValueNotifier<bool>(false);

  LoginScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final double screenWidth = DeviceSpecs.getWidth(context);
    final authBloc = BlocProvider.of<AuthorizationBloc>(context);

    return Scaffold(
      appBar: AppBar(
        leading: _buildLeadingIcon(context),
        automaticallyImplyLeading: false,
        scrolledUnderElevation: 0,
      ),
      body: SafeArea(
          child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 5),
              HeroImage(assetsLink: loginHeroImage, width: screenWidth),
              const SizedBox(height: 5),
              const Text(
                'Welcome to FitConnect',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'Plan your workouts and connect with friends for a healthier lifestyle!',
                style: TextStyle(fontSize: 16, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              SizedBox(
                  height: 50,
                  child: TextInputCustom(
                      leadingIcon: Iconsax.sms,
                      validator: (value) => null,
                      controller: _emailController,
                      label: 'Email',
                      hint: 'Example@gmail.com')),
              const SizedBox(height: 20),
              SizedBox(
                  height: 50,
                  child: TextInputCustom(
                      leadingIcon: Iconsax.lock,
                      validator: (value) => null,
                      controller: _passwordController,
                      obsecure: true,
                      label: 'Password',
                      hint: 'Password must be at least 8 characters')),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildCheckbox(),
                  TextButtonCustom(
                      text: 'Forgot password', onPressed: () => null)
                ],
              ),
              _buildLoginButton(authBloc, screenWidth),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account?"),
                  TextButtonCustom(
                    text: 'Sign up now',
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => RegisterScreen(),
                        ),
                      );
                    },
                  ),
                ],
              ),
              BlocConsumer<AuthorizationBloc, AuthState>(
                listener: (context, state) {
                  if (state is Authenticated) {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return CustomPopup(
                          showReturn: false,
                          title: '',
                          content: 'Sign in successful',
                          confirmText: 'OK',
                          onConfirm: () {
                            Navigator.of(context).pop();
                            Navigator.of(context).pushNamedAndRemoveUntil(
                              '/home',
                              (Route<dynamic> route) => false,
                            );
                          },
                        );
                      },
                    );
                  }
                },
                builder: (context, state) {
                  if (state is LoadingAuthState) {
                    return const CircularProgressIndicator();
                  } else if (state is AuthFailed) {
                    return Text(state.failure.message,
                        style:
                            const TextStyle(color: Colors.red, fontSize: 16));
                  } else if (state is Authenticated) {
                    final userBloc = BlocProvider.of<UserBloc>(context);
                    userBloc.add(GetUserDetailEvent());
                    return const Text('Sign in successful',
                        style: TextStyle(color: Colors.green, fontSize: 16));
                  } else {
                    return const SizedBox.shrink();
                  }
                },
              ),
            ],
          ),
        ),
      )),
    );
  }

  Widget _buildLeadingIcon(BuildContext context) {
    return IconButton(
      icon: const Icon(Iconsax.arrow_left_2),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );
  }

  Widget _buildCheckbox() {
    return ValueListenableBuilder<bool>(
      valueListenable: _rememberMeNotifier,
      builder: (context, value, child) {
        return CheckboxCustom(
          value: value,
          label: 'Remember password',
          onChanged: (bool? newValue) {
            _rememberMeNotifier.value = newValue ?? false;
          },
        );
      },
    );
  }

  Widget _buildLoginButton(AuthorizationBloc bloc, double screenWidth) {
    return Container(
        padding: const EdgeInsets.all(0),
        width: screenWidth,
        child: FilledButtonCustom(
            text: 'Sign in',
            onPressed: () {
              final email = _emailController.text;
              final password = _passwordController.text;
              final rememberMe = _rememberMeNotifier.value;
              bloc.add(LoginRequested(email, password, rememberMe));
            }));
  }
}
