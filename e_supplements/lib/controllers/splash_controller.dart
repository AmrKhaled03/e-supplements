import 'package:e_supplements/constant/app_strings.dart';
import 'package:e_supplements/controllers/auth_controller.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  AuthController authController = Get.find<AuthController>();

  Future<void> getData() async {
    Future.delayed(Duration(seconds: 5), () async {
      await authController.loadData();
       if (authController.user != null) {
      if (authController.user!.role == "Admin") {
        Get.offAllNamed(AppStrings.adminRoute);
      } else {
        Get.offAllNamed(AppStrings.homeRoute);
      }
    } else {
      Get.offAllNamed(AppStrings.registerRoute);
    }
    });
  }

  @override
  void onInit() {
    getData();
    super.onInit();
  }
}
