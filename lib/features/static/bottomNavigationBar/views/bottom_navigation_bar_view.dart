import 'package:desa/utils/constants/app_colors.dart';
import 'package:desa/utils/constants/app_sizer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../controllers/bottom_navigation_bar_controller.dart';

class BottomNavigationBarView extends StatelessWidget {
  const BottomNavigationBarView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(BottomNavigationBarController());

    return Scaffold(
      body: Obx(
        () => AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          child: controller.screens[controller.selectedIndex.value],
        ),
      ),
      bottomNavigationBar: Obx(
        () => Container(
          decoration: BoxDecoration(boxShadow: [
            BoxShadow(
                color: AppColor.greyTextColor.withOpacity(0.2),
                blurRadius: 20,
                spreadRadius: 0.1)
          ]),
          height: AppRes.height * 0.12,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSizer.width * 0.025),
            child: BottomNavigationBar(
              currentIndex: controller.selectedIndex.value,
              onTap: (index) {
                controller.changeTabIndex(index);
              },
              elevation: 30,
              items: [
                BottomNavigationBarItem(
                  icon:
                      _buildIcon('assets/bottomBarSvgIcons/home_active.svg', 0),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon:
                      _buildIcon('assets/bottomBarSvgIcons/food_active.svg', 1),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                      'assets/bottomBarSvgIcons/exercise_active.svg', 2),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                      'assets/bottomBarSvgIcons/process_active.svg', 3),
                  label: '',
                ),
                BottomNavigationBarItem(
                  icon: _buildIcon(
                      'assets/bottomBarSvgIcons/profile_active.svg', 4),
                  label: '',
                ),
              ],
              selectedItemColor: AppColor.primaryColor1,
              unselectedItemColor: Colors.grey,
              showUnselectedLabels: false,
              type: BottomNavigationBarType.fixed,
              backgroundColor: AppColor.appBackgroundColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(String assetPath, int index) {
    final controller = BottomNavigationBarController.instance;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: controller.selectedIndex.value == index
                ? AppRes.height * 0.01
                : 0.0,
          ),
          child: SvgPicture.asset(
            assetPath,
            color: controller.selectedIndex.value == index
                ? AppColor.primaryColor1
                : Colors.grey,
          ),
        ),
        if (controller.selectedIndex.value == index)
          Column(
            children: [
              SizedBox(height: AppRes.height * 0.005),
              CircleAvatar(
                radius: AppSizer.width * 0.005,
                backgroundColor: AppColor.primaryColor1,
              ),
            ],
          ),
      ],
    );
  }
}
