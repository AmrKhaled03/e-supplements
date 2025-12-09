import 'package:e_supplements/constant/app_strings.dart';
import 'package:e_supplements/views/widgets/appbar_widget.dart';
import 'package:e_supplements/views/widgets/big_container.dart';
import 'package:e_supplements/views/widgets/small_container.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends GetWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppbarWidget(title: AppStrings.appTitle),
        body: Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                BigContainer(
                  title: "Profile",
                  color: Colors.black,
                  icon: Icons.account_box,
                  link: AppStrings.profileRoute,
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: SmallContainer(
                        link:
                            "assets/images/Vitamin complex pharmaceutical capsule vector realistic illustration | Premium Vector.jpg",
                        title: "Products",
                        ref: AppStrings.productsListRoute,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: SmallContainer(
                        link: "assets/images/trolley.png",
                        title: "Cart",
                        ref: AppStrings.cartRoute,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
