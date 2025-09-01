import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:fitconnect/presentation/screens/account_screen/account_information_screen.dart';
import 'package:fitconnect/presentation/screens/personal_screen/notifications_screen.dart';
import 'package:fitconnect/presentation/screens/personal_screen/security_screen.dart';
import 'package:fitconnect/presentation/themes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fitconnect/presentation/blocs/AuthBloc/auth_bloc.dart';
import 'package:fitconnect/presentation/blocs/AuthBloc/auth_events.dart';

class InformationManagerScreen extends StatelessWidget {
  const InformationManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 20),
              _buildUserProfile(),
              const SizedBox(height: 20),
              _buildHeader(),
              const SizedBox(height: 20),
              _buildOptionMenu(context),
              const Spacer(),
              _buildLogoutButton(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUserProfile() {
    return Row(
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.primaryColor,
              width: 2,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(40),
            child: Image.network(
              'https://lh3.googleusercontent.com/a-/ALV-UjXmadnVVPxCUpM1VP_MsC7ZWgrzEjn8t5gXlBPVFT0oM1fUXW2j=s120-c-rp-mo-br100',
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Tien Nhat',
                style: AppTextStyles.heading2.copyWith(
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'user2@gmail.com',
                style: AppTextStyles.body2.copyWith(
                  color: Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          'Personal Information',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildOptionMenu(BuildContext context) {
    return Column(
      children: [
        _buildOptionItem(context, 'Account Information', Iconsax.profile_circle,
            const AccountInformationScreen()),
        _buildOptionItem(context, 'Password & Security', Iconsax.shield_tick,
            const SecurityScreen()),
        const Divider(),
        _buildOptionItem(context, 'My Reports', Iconsax.warning_2, null),
        _buildOptionItem(context, 'My Notifications', Iconsax.notification,
            const NotificationsScreen()),
        const Divider(),
        _buildOptionItem(context, 'Switch Account', Iconsax.user_tag, null),
        _buildOptionItem(context, 'Logout', Iconsax.logout, null),
      ],
    );
  }

  Widget _buildOptionItem(
      BuildContext context, String title, IconData icon, Widget? screen) {
    return ListTile(
      leading: Icon(icon, size: 26),
      title: Text(title),
      onTap: () {
        if (screen != null) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => screen),
          );
        }
      },
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 50,
            child: FilledButton(
              onPressed: () {
                BlocProvider.of<AuthorizationBloc>(context)
                    .add(LogoutRequested());
                Navigator.of(context)
                    .pushNamedAndRemoveUntil('/login', (route) => false);
              },
              child: const Text(
                'Logout',
                style: AppTextStyles.body1Semibold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
