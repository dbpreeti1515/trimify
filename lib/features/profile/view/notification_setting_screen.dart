import 'package:desa/utils/components/text/app_text.dart';
import 'package:desa/utils/constants/app_colors.dart';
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
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyManropeText(text: 'Push Notifications',fontSize: AppSizer.width*0.04,),
                  Switch(value: true,
                      activeColor:  AppColor.primaryColor1,

                      onChanged: (value) {

                  })
                ],
              ),
            ],
          ),
        ));
  }
}
