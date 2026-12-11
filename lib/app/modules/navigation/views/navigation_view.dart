import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

import '../../../widgets/bottom_nav_bar.dart';
import '../../home/views/home_view.dart';
import '../controllers/navigation_controller.dart';

class NavigationView extends GetView<NavigationController> {
  const NavigationView({super.key});

  static const _navItems = [
    BottomNavItem(
      label: 'Home',
      icon: PhosphorIconsBold.house,
      activeIcon: PhosphorIconsFill.house,
    ),
    BottomNavItem(
      label: 'Jatah',
      icon: PhosphorIconsBold.wallet,
      activeIcon: PhosphorIconsFill.wallet,
    ),
    BottomNavItem(
      label: 'Nego',
      icon: PhosphorIconsBold.scales,
      activeIcon: PhosphorIconsFill.scales,
    ),
    BottomNavItem(
      label: 'Profil',
      icon: PhosphorIconsBold.user,
      activeIcon: PhosphorIconsFill.user,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: const HomeView(),
      bottomNavigationBar: Obx(
        () => BottomNavBar(
          items: _navItems,
          currentIndex: controller.selectedTabIndex.value,
          onTap: controller.selectTab,
        ),
      ),
    );
  }
}
