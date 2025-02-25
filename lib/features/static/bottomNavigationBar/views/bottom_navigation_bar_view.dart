import 'package:desa/utils/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

// Stateful navigation based on:
// https://github.com/flutter/packages/blob/main/packages/go_router/example/lib/stateful_shell_route.dart
class ScaffoldWithNestedNavigation extends StatelessWidget {
  const ScaffoldWithNestedNavigation({
    Key? key,
    required this.navigationShell,
  }) : super(key: key ?? const ValueKey('ScaffoldWithNestedNavigation'));
  final StatefulNavigationShell navigationShell;

  void _goBranch(int index) {
    navigationShell.goBranch(
      index,
      // A common pattern when using bottom navigation bars is to support
      // navigating to the initial location when tapping the item that is
      // already active. This example demonstrates how to support this behavior,
      // using the initialLocation parameter of goBranch.
      initialLocation: index == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldWithNavigationBar(
      body: navigationShell,
      currentIndex: navigationShell.currentIndex,
      onDestinationSelected: _goBranch,
    );
  }
}

class ScaffoldWithNavigationBar extends StatelessWidget {
  const ScaffoldWithNavigationBar({
    super.key,
    required this.body,
    required this.currentIndex,
    required this.onDestinationSelected,
  });

  final Widget body;
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: body,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColor.greyTextColor.withOpacity(0.2),
              blurRadius: 20,
              spreadRadius: 0.1,
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(width * 0.025),
          child: BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: onDestinationSelected,
            elevation: 30,
            items: [
              BottomNavigationBarItem(
                icon: _buildIcon(
                  'assets/bottomBarSvgIcons/home_active.svg',
                  0,
                  context,
                  currentIndex,
                ),
                label: '',
                tooltip: 'Home',
              ),
              BottomNavigationBarItem(
                icon: _buildIcon(
                  'assets/bottomBarSvgIcons/food_active.svg',
                  1,
                  context,
                  currentIndex,
                ),
                label: '',
                tooltip: 'Nutrition',
              ),
              BottomNavigationBarItem(
                icon: _buildIcon(
                  'assets/bottomBarSvgIcons/exercise_active.svg',
                  2,
                  context,
                  currentIndex,
                ),
                label: '',
                tooltip: 'Fitness',
              ),
              BottomNavigationBarItem(
                icon: _buildIcon(
                  'assets/bottomBarSvgIcons/process_active.svg',
                  3,
                  context,
                  currentIndex,
                ),
                label: '',
                tooltip: 'Progress',
              ),
              BottomNavigationBarItem(
                icon: _buildIcon(
                  'assets/bottomBarSvgIcons/profile_active.svg',
                  4,
                  context,
                  currentIndex,
                ),
                label: '',
                tooltip: 'Profile',
              ),
            ],
            selectedItemColor: AppColor.primaryColor1,
            unselectedItemColor: Colors.grey,
            showUnselectedLabels: false,
            showSelectedLabels: false,
            type: BottomNavigationBarType.shifting,
            backgroundColor: AppColor.appBackgroundColor,
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(
    String assetPath,
    int index,
    BuildContext context,
    int currentIndex,
  ) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: currentIndex == index ? height * 0.01 : 0.0,
          ),
          child: SvgPicture.asset(
            assetPath,
            color: currentIndex == index ? AppColor.primaryColor1 : Colors.grey,
          ),
        ),
        if (currentIndex == index)
          Column(
            children: [
              SizedBox(height: height * 0.005),
              CircleAvatar(
                radius: width * 0.005,
                backgroundColor: AppColor.primaryColor1,
              ),
            ],
          ),
      ],
    );
  }
}

// class ScaffoldWithNavigationBar extends StatelessWidget {
//   const ScaffoldWithNavigationBar({
//     super.key,
//     required this.body,
//     required this.currentIndex,
//     required this.onDestinationSelected,
//     required this.index,
//   });
//   final Widget body;
//   final int currentIndex;
//   final ValueChanged<int> onDestinationSelected;
//   final int index;

//   @override
//   Widget build(BuildContext context) {

//     return Scaffold(
//       body: body,
//       bottomNavigationBar: NavigationBar(
//         selectedIndex: currentIndex,
//         destinations: const [
//           // products
//           NavigationDestination(
//             icon: Icon(Icons.work_outline),
//             selectedIcon: Icon(Icons.work),
//             label: 'Home',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.view_headline_outlined),
//             selectedIcon: Icon(Icons.view_headline),
//             label: 'Nutrition',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.fitness_center),
//             selectedIcon: Icon(Icons.fitness_center),
//             label: 'Fitness',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.person_outline),
//             selectedIcon: Icon(Icons.person),
//             label: 'Progress',
//           ),
//           NavigationDestination(
//             icon: Icon(Icons.person_outline),
//             selectedIcon: Icon(Icons.person),
//             label: 'Account',
//           ),
//         ],
//         onDestinationSelected: onDestinationSelected,
//       ),
//     );
//   }
// }

/// -------------------------------------------------------------------------

// class BottomNavigationBarView extends StatelessWidget {
//   const BottomNavigationBarView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final controller = Get.put(BottomNavigationBarController());
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Scaffold(
//       body: Obx(
//         () => AnimatedSwitcher(
//           duration: const Duration(milliseconds: 500),
//           transitionBuilder: (child, animation) {
//             return FadeTransition(
//               opacity: animation,
//               child: child,
//             );
//           },
//           child: controller.screens[controller.selectedIndex.value],
//         ),
//       ),
//       bottomNavigationBar: Obx(
//         () => Container(
//           decoration: BoxDecoration(boxShadow: [
//             BoxShadow(
//               color: AppColor.greyTextColor.withOpacity(0.2),
//               blurRadius: 20,
//               spreadRadius: 0.1,
//             )
//           ]),
//           // height: height * 0.1,
//           child: ClipRRect(
//             borderRadius: BorderRadius.circular(width * 0.025),
//             child: BottomNavigationBar(
//               currentIndex: controller.selectedIndex.value,
//               onTap: (index) {
//                 controller.changeTabIndex(index);
//               },
//               elevation: 30,
//               items: [
//                 BottomNavigationBarItem(
//                   icon: _buildIcon(
//                       'assets/bottomBarSvgIcons/home_active.svg', 0, context),
//                   label: '',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: _buildIcon(
//                       'assets/bottomBarSvgIcons/food_active.svg', 1, context),
//                   label: '',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: _buildIcon(
//                       'assets/bottomBarSvgIcons/exercise_active.svg',
//                       2,
//                       context),
//                   label: '',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: _buildIcon(
//                       'assets/bottomBarSvgIcons/process_active.svg',
//                       3,
//                       context),
//                   label: '',
//                 ),
//                 BottomNavigationBarItem(
//                   icon: _buildIcon(
//                       'assets/bottomBarSvgIcons/profile_active.svg',
//                       4,
//                       context),
//                   label: '',
//                 ),
//               ],
//               selectedItemColor: AppColor.primaryColor1,
//               unselectedItemColor: Colors.grey,
//               showUnselectedLabels: false,
//               type: BottomNavigationBarType.fixed,
//               backgroundColor: AppColor.appBackgroundColor,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildIcon(String assetPath, int index, BuildContext context) {
//     final controller = BottomNavigationBarController.instance;
//     final height = MediaQuery.sizeOf(context).height;
//     final width = MediaQuery.sizeOf(context).width;
//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         Padding(
//           padding: EdgeInsets.only(
//             top: controller.selectedIndex.value == index ? height * 0.01 : 0.0,
//           ),
//           child: SvgPicture.asset(
//             assetPath,
//             color: controller.selectedIndex.value == index
//                 ? AppColor.primaryColor1
//                 : Colors.grey,
//           ),
//         ),
//         if (controller.selectedIndex.value == index)
//           Column(
//             children: [
//               SizedBox(height: height * 0.005),
//               CircleAvatar(
//                 radius: width * 0.005,
//                 backgroundColor: AppColor.primaryColor1,
//               ),
//             ],
//           ),
//       ],
//     );
//   }
// }
