import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_plus/iconsax_plus.dart';

import '../../../widgets/bottom_nav_bar.dart';
import '../../home/views/home_view.dart';
import '../controllers/navigation_controller.dart';

class NavigationView extends GetView<NavigationController> {
  const NavigationView({super.key});

  static const _navItems = [
    BottomNavItem(
      label: 'Home',
      icon: IconsaxPlusLinear.home_2,
      activeIcon: IconsaxPlusBold.home_2,
    ),
    BottomNavItem(
      label: 'Jatah',
      icon: IconsaxPlusLinear.wallet_2,
      activeIcon: IconsaxPlusBold.wallet_2,
    ),
    BottomNavItem(
      label: 'Nego',
      icon: IconsaxPlusLinear.key,
      activeIcon: IconsaxPlusBold.key,
    ),
    BottomNavItem(
      label: 'Profil',
      icon: IconsaxPlusLinear.user,
      activeIcon: IconsaxPlusBold.user,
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
