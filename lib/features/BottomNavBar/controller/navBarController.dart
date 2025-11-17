import 'package:get/get.dart';

class BottomNavController extends GetxController {
  final selectedIndex = 1.obs; // default to Tasks tab

  void changeTab(int idx) {
    selectedIndex.value = idx;
  }
}
