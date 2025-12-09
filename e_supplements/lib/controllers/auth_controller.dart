import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_supplements/constant/app_strings.dart';
import 'package:e_supplements/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthController extends GetxController {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  List<UserModel> users = [];
  String? currentId;
  UserModel? user;
  bool isLoading = false;
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  String? selectedRole;
  bool canSelectRole = true;
  void chooseRole({required String role}) {
    selectedRole = role;
    update();
  }

  Future<void> getUsers() async {
    QuerySnapshot result = await firebaseFirestore.collection("users").get();
    List<QueryDocumentSnapshot<Object?>> documents = result.docs;
    users.assignAll(
      documents.map((document) {
        return UserModel.fromJson(document.data() as Map<String, dynamic>);
      }).toList(),
    );

    debugPrint("Users count: ${users.length}");
  }

  void clearData() {
    emailController.clear();
    nameController.clear();
    passwordController.clear();
    selectedRole = "";
  }

  bool checkValid() {
    if (emailController.text.isEmpty ||
        passwordController.text.isEmpty ||
        nameController.text.isEmpty) {
      Get.snackbar(
        "Invalid Data",
        "Please enter a valid data.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return false;
    } else {
      return true;
    }
  }

  Future<void> register() async {
    isLoading = true;
    update();
    try {
      checkValid();
      if (!RegExp(
        r"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
      ).hasMatch(emailController.text)) {
        Get.snackbar(
          "Invalid Email",
          "Please enter a valid email address.",
          snackPosition: SnackPosition.BOTTOM,
        );
        isLoading = false;
        update();
        return;
      }

      UserCredential userCredential = await firebaseAuth
          .createUserWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );
      String id = userCredential.user!.uid;
      String role = canSelectRole ? (selectedRole ?? "User") : "User";
      UserModel newUser = UserModel(
        email: emailController.text.trim(),
        id: id,
        name: nameController.text.trim(),
        password: passwordController.text.trim(),
        role: role,
      );

      await firebaseFirestore.collection("users").doc(id).set(newUser.toJson());
      users.add(newUser);
      Fluttertoast.showToast(
        msg: "Registered Successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
      );
      clearData();
      update();
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Error: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> login() async {
    isLoading = true;
    update();
    try {
      UserCredential userCredential = await firebaseAuth
          .signInWithEmailAndPassword(
            email: emailController.text.trim(),
            password: passwordController.text.trim(),
          );
      currentId = userCredential.user!.uid;
      await getUserData();
      if (user == null) {
        Fluttertoast.showToast(
          msg: "User data not found. Please contact support.",
          toastLength: Toast.LENGTH_LONG,
          gravity: ToastGravity.TOP,
          backgroundColor: Colors.green,
        );
        await firebaseAuth.signOut();
        isLoading = false;
        update();
        return;
      }
      await saveShared(
        name: user!.name,
        id: currentId.toString(),
        email: user!.email,
        role: user!.role,
      );
      if (user!.role == "Admin") {
        Get.offAllNamed(AppStrings.adminRoute);
      } else {
        Get.offAllNamed(AppStrings.homeRoute);
      }
      Fluttertoast.showToast(
        msg: "Logged in Successfully",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
      );
      clearData();
      update();
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Error: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> getUserData() async {
    if (currentId == null) return;
    isLoading = true;
    update();
    try {
      DocumentSnapshot doc = await firebaseFirestore
          .collection("users")
          .doc(currentId)
          .get();
      if (doc.exists) {
        user = UserModel.fromJson(doc.data() as Map<String, dynamic>);
        nameController.text = user!.name;
        emailController.text = user!.email;
        passwordController.text = user!.password;
        selectedRole = user!.role;
        update();
      } else {
        debugPrint("User not found in Firestore");
        user = null;
      }
    } catch (e) {
      debugPrint("Error fetching user data: $e");
      user = null;
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> saveShared({
    required String id,
    required String name,
    required String email,
    required String role,
  }) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString("id", id);
    pref.setString("name", name);
    pref.setString("email", email);
    pref.setString("role", role);
  }

  Future<void> loadData() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    final String? id = pref.getString('id');
    final String? name = pref.getString("name");
    if (id != null && id.isNotEmpty) {
      currentId = id;
      nameController.text = name ?? "";
      await getUserData();
    }
  }

  Future<void> logout() async {
    isLoading = true;
    update();
    try {
      await firebaseAuth.signOut();
      SharedPreferences pref = await SharedPreferences.getInstance();
      await pref.clear();
      user = null;
      currentId = null;
      clearData();
      Get.offAllNamed(AppStrings.registerRoute);
      update();
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Error: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> checkAdminExists() async {
    try {
      QuerySnapshot snapshot = await firebaseFirestore
          .collection("users")
          .where("role", isEqualTo: "Admin")
          .get();
      canSelectRole = snapshot.docs.isEmpty;
      update();
    } catch (e) {
      debugPrint("Error checking admin: $e");
      Fluttertoast.showToast(
        msg: "Error: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
      );
      canSelectRole = true;
      update();
    }
  }

  Future<void> updateProfile({required String userName}) async {
    isLoading = true;
    update();
    try {
      await firebaseFirestore.collection("users").doc(currentId).update({
        "name": userName,
      });

      if (user != null) {
        UserModel updatedName = users.firstWhere(
          (user) => user.id == currentId,
        );
        updatedName.updateProfile(name: userName);
        user!.name = userName;
      }
      SharedPreferences pref = await SharedPreferences.getInstance();
      pref.setString("name", userName);
      Fluttertoast.showToast(
        msg: "Profile updated successfully",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
      );
      update();
    } catch (e) {
      Fluttertoast.showToast(
        msg: "Error: $e",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
      );
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> initData() async {
    isLoading = true;
    update();
    try {
      await Future.wait([getUsers(), checkAdminExists(), loadData()]);
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> refreshData() async {
    await initData();
    update();
  }

  @override
  void onInit() {
    initData();
    super.onInit();
  }
}
