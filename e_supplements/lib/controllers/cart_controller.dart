import 'package:e_supplements/controllers/auth_controller.dart';
import 'package:e_supplements/controllers/products_controller.dart';
import 'package:e_supplements/models/admin/products_model.dart';
import 'package:e_supplements/models/api/firebase_services.dart';
import 'package:e_supplements/models/user/cart_model.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  AuthController authController = Get.find<AuthController>();
  FirebaseServices firebaseServices = FirebaseServices();
  List<CartModel> cart = [];
  ProductsController productsController = Get.find<ProductsController>();
  bool isLoading = false;
  Future<void> getUserCart() async {
    isLoading = true;
    update();
    try {
      await authController.getUserData();
      cart = await firebaseServices.getCartUser(
        userId: authController.currentId.toString(),
      );
      update();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> addToCart({required ProductsModel product}) async {
    if (authController.currentId == null) return;
    bool exists = cart.any((cartItem) => cartItem.productId == product.id);

    if (exists) {
      Fluttertoast.showToast(
        msg: "Product Is Already In The cart!",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.black,
      );
      return;
    }
    isLoading = true;
    update();
    try {
      await firebaseServices.insertCart(
        productsModel: product,
        userName: authController.user!.name,
        userEmail: authController.user!.email,
        userId: authController.currentId.toString(),
      );
      CartModel newCart = CartModel(
        productId: product.id,
        productsModel: product,
        userId: authController.currentId.toString(),
        userEmail: authController.user!.email,
        userName: authController.user!.name,
      );
      cart.add(newCart);
      Fluttertoast.showToast(
        msg: "Product Is Added Successfully !",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
      );
      update();
    } catch (e) {
      debugPrint(e.toString());
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> deleteCart({required String id}) async {
    isLoading = true;
    update();
    try {
      await firebaseServices.deleteCart(id: id);
      cart.removeWhere((item) => item.productId == id);
      Fluttertoast.showToast(
        msg: "Product Is Deleted Successfully !",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
      );
      update();
    } catch (e) {
      debugPrint(e.toString());
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  void onInit() {
    getUserCart();
    super.onInit();
  }
}
