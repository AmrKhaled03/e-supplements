import 'package:e_supplements/controllers/auth_controller.dart';
import 'package:e_supplements/controllers/cart_controller.dart';
import 'package:e_supplements/controllers/products_controller.dart';
import 'package:e_supplements/controllers/splash_controller.dart';
import 'package:e_supplements/controllers/users_controller.dart';
import 'package:get/instance_manager.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SplashController(), fenix: true);
    Get.lazyPut(() => UsersController(), fenix: true);
    Get.lazyPut(() => ProductsController(), fenix: true);
    Get.lazyPut(() => CartController(), fenix: true);
    Get.put(AuthController(), permanent: true);
  }
}
