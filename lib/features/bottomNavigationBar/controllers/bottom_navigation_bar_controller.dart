import 'package:desa/features/home/views/home_view.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

class BottomNavigationBarController extends GetxController {
  var selectedIndex = 0.obs;
  final List<Widget> screens = [
    const Center(child: HomeView()),
    const Center(child: Text("Search Screen")),
    const Center(child: Text("Notifications Screen")),
    const Center(child: Text("Notifications Screen")),
    const Center(child: Text("Profile Screen")),
  ];

  Widget get currentScreen => screens[selectedIndex.value];

  void changeTabIndex(int index) {
    selectedIndex.value = index;
  }
}
