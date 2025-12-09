import 'package:e_supplements/constant/app_strings.dart';
import 'package:e_supplements/controllers/auth_controller.dart';
import 'package:e_supplements/views/widgets/appbar_widget.dart';
import 'package:e_supplements/views/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends GetWidget<AuthController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppbarWidget(title: "Login"),
        body: GetBuilder<AuthController>(
          builder: (controller) {
            return controller.isLoading
                ? LoadingWidget()
                : Center(
                    child: Padding(
                      padding: EdgeInsetsGeometry.all(20),
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Image.asset(
                              "assets/images/customer-service.png",
                              width: 300,
                              height: 300,
                            ),
                            const SizedBox(height: 20),
                            TextFormField(
                              controller: controller.emailController,
                              style: TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.green),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(25),
                                  borderSide: BorderSide(
                                    color: Colors.blueAccent,
                                  ),
                                ),
                                hintText: "Enter Your Email",
                                suffixIcon: Icon(
                                  Icons.email,
                                  color: Colors.black,
                                ),
                                labelText: "Email Address",
                                labelStyle: TextStyle(color: Colors.black),
                              ),
                            ),
                            const SizedBox(height: 20),
                            TextFormField(
                              controller: controller.passwordController,
                              style: TextStyle(color: Colors.black),
                              decoration: InputDecoration(
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(color: Colors.green),
                                  borderRadius: BorderRadius.circular(25),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(25),
                                  borderSide: BorderSide(
                                    color: Colors.blueAccent,
                                  ),
                                ),
                                hintText: "Enter Your Password",
                                suffixIcon: Icon(
                                  Icons.password,
                                  color: Colors.black,
                                ),
                                labelText: "Password",
                                labelStyle: TextStyle(color: Colors.black),
                              ),
                              obscureText: true,
                            ),
                            const SizedBox(height: 20),
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: TextButton(
                                style: ButtonStyle(
                                  backgroundColor: WidgetStatePropertyAll(
                                    Colors.green,
                                  ),
                                ),
                                onPressed: () {
                                  controller.login();
                                },
                                child: Text(
                                  "Loin",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 25,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("You Need To Register ?"),
                                TextButton(
                                  onPressed: () {
                                    Get.toNamed(AppStrings.registerRoute);
                                  },
                                  child: Text("Register"),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
          },
        ),
      ),
    );
  }
}
