import 'package:flutter/material.dart';
import 'package:toss_app/core/companents/custom_app_bar.dart';
import 'package:toss_app/features/settings/widgets/setting_list.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Settings'),
      body: Column(
        children: [
          SizedBox(height: 20),
          SettingsList(
            icon: Icons.security,
            title: 'Privacy Policy',
            onTap: () {},
          ),
          SettingsList(
            icon: Icons.description,
            title: 'Terms of Use',
            onTap: () {},
          ),
          SettingsList(
            icon: Icons.share, 
            title: 'Share App', 
            onTap: () {}),
          SettingsList(
            icon: Icons.chat_bubble_outline,
            title: 'Support',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
