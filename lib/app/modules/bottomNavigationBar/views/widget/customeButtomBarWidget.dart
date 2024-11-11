import 'package:desa/app/modules/bottomNavigationBar/controllers/bottom_navigation_bar_controller.dart';
import 'package:desa/utils/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class CustomBottomNavigationBar extends StatelessWidget {
   CustomBottomNavigationBar({super.key});
  // final controller = Get.put(NavController());
   BottomNavigationBarController controller = Get.put(BottomNavigationBarController());
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            offset: Offset(0, -1),
            blurRadius: 10,
            color: Colors.black12,
          ),
        ],
      ),
      child: Obx(() {
        // var controller = Get.find<NavController>();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildNavItem("assets/bottomBarSvgIcons/home-6-fill.svg","assets/bottomBarSvgIcons/home-6-fill.svg", "1", 0, controller),
            _buildNavItem("assets/bottomBarSvgIcons/home-6-fill.svg","assets/bottomBarSvgIcons/home-6-fill.svg", "1", 0, controller),
            // _buildNavItem(AppSvg.heart,AppSvg.heartOutline, AppText.matches, 1, controller),
            // _buildNavItem(AppSvg.message,AppSvg.messageOutline, AppText.chats, 2, controller),
            // _buildNavItem(AppSvg.profile,AppSvg.userOutline, AppText.profile, 3, controller),
            // _buildNavItem(AppSvg.profile,AppSvg.userOutline, AppText.profile, 3, controller),
          ],
        );
      }),
    );
  }

  Widget _buildNavItem(String selectIcon,String icon, String label, int index, BottomNavigationBarController controller) {
    bool isSelected = index == controller.selectedIndex.value;
    return GestureDetector(
      onTap: () => controller.changeTabIndex(index),
      child: Container(
        height: Get.height * 0.052,
        margin:  EdgeInsets.symmetric(vertical:  Get.height * 0.012,),

        padding:  EdgeInsets.symmetric(vertical: Get.height * 0.01,
          horizontal: Get.width * 0.03),
        decoration: BoxDecoration(

          // color: isSelected ? AppColor.primaryColor1 : Colors.white,

          borderRadius: BorderRadius.circular(20),

        ),
        child: isSelected? Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              selectIcon,
              // color: Colors.white,
              height: Get.height * 0.02,
              width: Get.width * 0.02,
            ),
            Container(

              width: 5,
              height: 5,
              decoration: BoxDecoration(
                color: AppColor.primaryColor1,
                shape: BoxShape.circle
              ),
            )
            // SizedBox(width: Get.width * 0.01),
            //
            // Text(
            //   label,
            //   // style: theme.textTheme.bodyMedium!.copyWith(
            //   //   color: AppColor.white,
            //   // )
            // ),
          ],
        ):  SvgPicture.asset(
          icon,
          // color: AppColor.primaryColor1,
        ),
      ),
    );
  }
}
