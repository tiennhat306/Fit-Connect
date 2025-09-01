import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:fitconnect/presentation/ui_component_resused/flare_icon.dart';
import 'package:fitconnect/presentation/blocs/AuthBloc/auth_bloc.dart';
import 'package:fitconnect/presentation/blocs/AuthBloc/auth_events.dart';
import 'package:fitconnect/presentation/blocs/AuthBloc/auth_state.dart';
import 'package:fitconnect/presentation/blocs/UserBloc/user_bloc.dart';
import 'package:fitconnect/presentation/blocs/UserBloc/user_events.dart';
import 'package:fitconnect/presentation/blocs/UserBloc/user_state.dart';
import 'package:fitconnect/presentation/screens/asset_links.dart';
import 'package:fitconnect/presentation/screens/device_specifications.dart';
import 'package:fitconnect/presentation/helper_widgets/button_custom.dart';
import 'package:fitconnect/presentation/helper_widgets/checkbox_custom.dart';
import 'package:fitconnect/presentation/helper_widgets/divider_custom.dart';
import 'package:fitconnect/presentation/helper_widgets/hero_image.dart';
import 'package:fitconnect/presentation/helper_widgets/icon_custom.dart';
import 'package:fitconnect/presentation/helper_widgets/text_input_custom.dart';
import 'package:dio/dio.dart';
import 'package:fitconnect/env/api_config.dart';
import 'package:fitconnect/env/config.dart';
import 'package:fitconnect/data/data_sources/dio_network/dio_network.dart';
import 'package:fitconnect/data/constant/endpoints.dart';

/// REGISTER SCREEN -> OTP AUTHENTICATION -> NICKNAME REGISTER SUBPAGE

class RegisterScreen extends StatelessWidget {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nicknameController = TextEditingController();
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authBloc = BlocProvider.of<AuthorizationBloc>(context);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                buildFlareIcon(),
                const SizedBox(height: 20),
                _buildDescriptionText(),
                const SizedBox(height: 30),
                _buildEmailInput(),
                const SizedBox(height: 20),
                _buildNicknameInput(),
                const SizedBox(height: 20),
                _buildFullNameInput(),
                const SizedBox(height: 20),
                _buildPasswordInput(),
                const SizedBox(height: 20),
                _buildConfirmPasswordInput(),
                const SizedBox(height: 30),
                _buildTermsCheckbox(),
                _buildRegisterButton(authBloc),
                const SizedBox(height: 10),
                const DividerCustom(text: 'Or sign in with'),
                const SizedBox(height: 10),
                _buildSocialLoginButtons(),
                _buildLoginLink(context),
                _buildBlocConsumer(authBloc),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDescriptionText() {
    return const Text(
      'Create your account to start planning workouts and connect with your fitness friends!',
      textAlign: TextAlign.center,
      style: TextStyle(
        letterSpacing: 0.3,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontFamily: 'Roboto',
      ),
    );
  }

  Widget _buildEmailInput() {
    return SizedBox(
      height: 60,
      child: TextInputCustom(
        validator: (value) => null,
        controller: _emailController,
        label: 'Enter your email',
        hint: 'example@gmail.com',
      ),
    );
  }

  Widget _buildNicknameInput() {
    return SizedBox(
      height: 60,
      child: TextInputCustom(
        validator: (value) => null,
        controller: _nicknameController,
        label: 'Enter your nickname',
        hint: 'e.g. johndoe123',
      ),
    );
  }

  Widget _buildFullNameInput() {
    return SizedBox(
      height: 60,
      child: TextInputCustom(
        validator: (value) => null,
        controller: _fullNameController,
        label: 'Enter your full name',
        hint: 'e.g. John Doe',
      ),
    );
  }

  Widget _buildPasswordInput() {
    return SizedBox(
      height: 60,
      child: TextInputCustom(
        validator: (value) => null,
        controller: _passwordController,
        obsecure: true,
        label: 'Enter password',
        hint: 'Password must be at least 8 characters',
      ),
    );
  }

  Widget _buildConfirmPasswordInput() {
    return SizedBox(
      height: 60,
      child: TextInputCustom(
        validator: (value) => null,
        controller: _confirmPasswordController,
        obsecure: true,
        label: 'Re-enter password',
        hint: 'Passwords must match',
      ),
    );
  }

  Widget _buildTermsCheckbox() {
    return Row(
      children: [
        const CheckboxCustom(value: false),
        const Text('I agree with'),
        TextButtonCustom(
          text: 'terms and conditions',
          onPressed: () => null,
          paddingLeft: 5,
          paddingRight: 5,
        ),
      ],
    );
  }

  Widget _buildRegisterButton(AuthorizationBloc authBloc) {
    return Row(
      children: [
        Expanded(
          child: FilledButtonCustom(
            text: 'Sign up now',
            onPressed: () {
              final email = _emailController.text;
              final nickname = _nicknameController.text;
              final fullName = _fullNameController.text;
              final password = _passwordController.text;
              authBloc
                  .add(RegisterRequested(email, password, nickname, fullName));
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSocialLoginButtons() {
    return const SizedBox.shrink();
  }

  Widget _buildLoginLink(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Already have an account?'),
        TextButtonCustom(
          text: 'Sign in now',
          onPressed: () {
            Navigator.of(context).pop();
          },
          paddingLeft: 10,
          paddingRight: 10,
        ),
      ],
    );
  }

  Widget _buildBlocConsumer(AuthorizationBloc authBloc) {
    return BlocConsumer<AuthorizationBloc, AuthState>(
      listener: (context, state) {
        if (state is RegisterSuccess) {
          final authBloc =
              BlocProvider.of<AuthorizationBloc>(context, listen: false);
          final userBloc = BlocProvider.of<UserBloc>(context, listen: false);
          print(
              '[RegisterScreen] AuthBloc hashCode before push: \\${authBloc.hashCode}');
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MultiBlocProvider(
                providers: [
                  BlocProvider.value(value: authBloc),
                  BlocProvider.value(value: userBloc),
                ],
                child: OTPAuthentication(email: _emailController.text),
              ),
            ),
          );
        } else if (state is RegisterFailed) {
          _showRegisterFailedDialog(context, state);
        }
      },
      builder: (context, state) {
        if (state is LoadingAuthState) {
          return const CircularProgressIndicator();
        }
        return const SizedBox.shrink();
      },
    );
  }

  void _showRegisterFailedDialog(BuildContext context, RegisterFailed state) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign up failed'),
        content: Text(state.failure.message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

/// NICKNAME REGISTER SUBPAG
/// @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
/// @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
/// @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

class NickNameRegisterSubPage extends StatelessWidget {
  const NickNameRegisterSubPage({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController nickNameController = TextEditingController();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: SafeArea(
          child: Column(
            children: [
              buildFlareIcon(),
              const SizedBox(height: 20),
              _buildDescriptionText(),
              const SizedBox(height: 30),
              _buildNicknameInput(nickNameController),
              const SizedBox(height: 30),
              _buildSubmitButton(context, nickNameController),
              _buildBlocListener(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDescriptionText() {
    return const Text(
      'Set yourself a nickname and everyone will call you by that nickname',
      textAlign: TextAlign.center,
      style: TextStyle(
        letterSpacing: 0.3,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontFamily: 'Roboto',
      ),
    );
  }

  Widget _buildNicknameInput(TextEditingController controller) {
    return SizedBox(
      height: 60,
      child: TextInputCustom(
        validator: (value) => null,
        controller: controller,
        label: 'Enter your display name',
        hint: 'Mona Lisa 123 unique',
      ),
    );
  }

  Widget _buildSubmitButton(
      BuildContext context, TextEditingController controller) {
    return Row(
      children: [
        Expanded(
          child: FilledButtonCustom(
            text: 'Confirm',
            onPressed: () {
              final nickName = controller.text;
              BlocProvider.of<UserBloc>(context).add(AddUserName(nickName));
            },
          ),
        ),
      ],
    );
  }

  Widget _buildBlocListener() {
    return BlocConsumer<UserBloc, UserState>(
      builder: (context, state) {
        if (state is UserLogedIn) {
          return Column(
            children: [
              const Text('Sign up successful'),
              Text('Hello ${state.user.nickname}'),
              Text('Email: ${state.user.email}'),
              Text('Profile Image: ${state.user.avatar}'),
            ],
          );
        } else {
          return const SizedBox.shrink();
        }
      },
      listener: (context, state) {
        if (state is LoadUserFailed) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Sign up failed'),
              content: Text(state.message),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Close'),
                ),
              ],
            ),
          );
        }
      },
    );
  }
}

/// @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
/// @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@
/// @@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@

class OTPAuthentication extends StatefulWidget {
  final String email;
  const OTPAuthentication({super.key, required this.email});

  @override
  State<OTPAuthentication> createState() => _OTPAuthenticationState();
}

class _OTPAuthenticationState extends State<OTPAuthentication> {
  String _otp = '';
  bool _loading = false;

  Future<void> _confirmOtp() async {
    if (_otp.length != 6) return;
    setState(() {
      _loading = true;
    });
    try {
      final response = await DioNetwork.appAPI.post(
        ApiEndpoints.verifyRegister,
        data: {
          'email': widget.email,
          'otp': _otp,
        },
      );
      setState(() {
        _loading = false;
      });
      String msg;
      if (response.statusCode == 204) {
        msg = 'OTP confirmed successfully!';
      } else if (response.data is Map && response.data['message'] != null) {
        msg = response.data['message'].toString();
      } else {
        msg = response.data?.toString() ?? 'Success!';
      }
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('OTP Confirmed'),
          content: Text(msg),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context)
                    .pushNamedAndRemoveUntil('/login', (route) => false);
              },
              child: const Text('OK'),
            ),
          ],
        ),
      );
    } catch (e) {
      setState(() {
        _loading = false;
      });
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('OTP Verification Failed'),
          content: Text(e.toString()),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = DeviceSpecs.getWidth(context);
    print(
        '[OTPAuthentication] AuthBloc hashCode in OTP: \\${BlocProvider.of<AuthorizationBloc>(context, listen: false).hashCode}');
    print('[OTPAuthentication] Build with email: \\${widget.email}');

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
        child: SafeArea(
          child: Column(
            children: [
              HeroImage(assetsLink: otpHeroImage, width: screenWidth),
              const SizedBox(height: 20),
              _buildDescriptionText(),
              const SizedBox(height: 30),
              _buildOTPInput(context),
              const SizedBox(height: 30),
              _buildSubmitButton(context),
              if (_loading)
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: CircularProgressIndicator(),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDescriptionText() {
    return const Text(
      'Enter the verification code sent to your email',
      textAlign: TextAlign.center,
      style: TextStyle(
        letterSpacing: 0.3,
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontFamily: 'Roboto',
      ),
    );
  }

  Widget _buildOTPInput(BuildContext context) {
    return OtpTextField(
      numberOfFields: 6,
      borderColor: Colors.grey,
      showFieldAsBox: true,
      focusedBorderColor: Colors.black,
      margin: const EdgeInsets.all(5),
      fieldWidth: 40,
      onCodeChanged: (code) {
        setState(() {
          _otp = code;
        });
        print('[OTPAuthentication] OTP changed: $code, email: ${widget.email}');
      },
      onSubmit: (String verificationCode) {
        setState(() {
          _otp = verificationCode;
        });
        print(
            '[OTPAuthentication] OTP submitted: $verificationCode, email: ${widget.email}');
        _confirmOtp();
      },
    );
  }

  Widget _buildSubmitButton(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButtonCustom(
            text: 'Confirm',
            onPressed: _otp.length == 6 && !_loading
                ? () {
                    print(
                        '[OTPAuthentication] Confirm button pressed with OTP: $_otp, email: ${widget.email}');
                    _confirmOtp();
                  }
                : null,
          ),
        ),
      ],
    );
  }
}
