import 'package:get/get.dart';

class ProfileScreenController extends GetxController {
  int navIndex = 4;

  void setNavIndex(int index) {
    navIndex = index;
    update();
  }
}
