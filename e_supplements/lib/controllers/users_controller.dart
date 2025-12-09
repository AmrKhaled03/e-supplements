import 'package:e_supplements/controllers/auth_controller.dart';
import 'package:e_supplements/models/user_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UsersController extends GetxController {
  AuthController authController = Get.find<AuthController>();
  String selectedRole = "All";
  List<UserModel> filteredUsers = [];
  bool isLoading = false;

  void filterUsers({required String role}) {
    isLoading = true;
    selectedRole = role;
    update();
    try {
      selectedRole = role;
      if (role == "Admin") {
        filteredUsers = authController.users
            .where((user) => user.role == "Admin")
            .toList();
      } else if (role == "User") {
        filteredUsers = authController.users
            .where((user) => user.role == "User")
            .toList();
      } else {
        filteredUsers.assignAll(authController.users);
      }
      update();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> getUsers() async {
    isLoading = true;
    update();
    try {
     await authController.getUsers();
      filteredUsers.assignAll(authController.users);
      update();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  @override
  void onInit() {
    getUsers();
    super.onInit();
  }
}
