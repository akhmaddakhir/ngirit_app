import 'package:get/get.dart';

class NavigationController extends GetxController {
  final selectedTabIndex = 0.obs;

  void selectTab(int index) {
    selectedTabIndex.value = index;
  }
}
