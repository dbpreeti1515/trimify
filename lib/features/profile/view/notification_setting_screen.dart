import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:desa/utils/resuableScreenStructure/resuable_screen_structure.dart';
import 'package:flutter/material.dart';

class NotificationSettingScreen extends StatelessWidget {
  const NotificationSettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ReusableScreenStructure(
        title: 'Notification Settings',
        description:
            'Customise your alerts to stay on track with your fitness goals.',
        bodyContent: Padding(
          padding:  EdgeInsets.symmetric(horizontal: AppSizer.horizontal20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              MyManropeText(text: 'Push Notifications'),
              Switch(value: true, onChanged: (value) {})
            ],
          ),
        ));
  }
}
