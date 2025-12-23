import 'package:flutter/material.dart';
import 'package:persistent_bottom_nav_bar/persistent_bottom_nav_bar.dart';
import '../modules/calender_screen.dart';
import '../modules/chat_screen.dart';
import '../modules/home_screen.dart';
import '../modules/settings_screen.dart';
import '../shared/styles/colors.dart';

class HealthcareHomeLayout extends StatelessWidget {
  const HealthcareHomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    List<Widget> screens = [
      HomeScreen(),
      CalenderScreen(),
      ChatScreen(),
      SettingsScreen(),
    ];

    return Scaffold(
      appBar: AppBar(toolbarHeight: 0.0),
      body: PersistentTabView(
        context,
        screens: screens,
        navBarHeight: 70.0,
        items: [
          PersistentBottomNavBarItem(
            icon: const Icon(Icons.home),
            activeColorPrimary: ColorManager.white,
            inactiveColorPrimary: ColorManager.grey,
            activeColorSecondary: ColorManager.blue,
            title: 'Home',
          ),
          PersistentBottomNavBarItem(
            icon: const Icon(Icons.calendar_today),
            activeColorPrimary: ColorManager.white,
            inactiveColorPrimary: ColorManager.grey,
            activeColorSecondary: ColorManager.blue,
            title: 'Calender',
          ),
          PersistentBottomNavBarItem(
            icon: const Icon(Icons.chat_bubble_outline),
            activeColorPrimary: ColorManager.white,
            inactiveColorPrimary: ColorManager.grey,
            activeColorSecondary: ColorManager.blue,
            title: 'Chat',
          ),
          PersistentBottomNavBarItem(
            icon: const Icon(Icons.settings),
            activeColorPrimary: ColorManager.white,
            inactiveColorPrimary: ColorManager.grey,
            activeColorSecondary: ColorManager.blue,
            title: 'Settings',
          ),
        ],
        margin: const EdgeInsets.all(20.0),
        backgroundColor: ColorManager.black,
        handleAndroidBackButtonPress: true,
        resizeToAvoidBottomInset: true,
        stateManagement: true,
        decoration: NavBarDecoration(borderRadius: BorderRadius.circular(20.0)),
        navBarStyle: NavBarStyle.style10,
      ),
    );
  }
}
