import 'package:e_supplements/controllers/users_controller.dart';
import 'package:e_supplements/models/user_model.dart';
import 'package:e_supplements/views/widgets/appbar_widget.dart';
import 'package:e_supplements/views/widgets/filter_buttons.dart';
import 'package:e_supplements/views/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UsersList extends GetWidget {
  const UsersList({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppbarWidget(title: "Users"),
        body: GetBuilder<UsersController>(
          builder: (controller) {
            return controller.isLoading
                ? LoadingWidget()
                : Padding(
                    padding: EdgeInsets.all(20),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: FilterButtons(
                                  title: "All",
                                  onTap: () =>
                                      controller.filterUsers(role: "All"),

                                  isActive: controller.selectedRole == "All",
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: FilterButtons(
                                  title: "Admin",
                                  onTap: () =>
                                      controller.filterUsers(role: "Admin"),
                                  isActive: controller.selectedRole == "Admin",
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: FilterButtons(
                                  title: "User",
                                  onTap: () =>
                                      controller.filterUsers(role: "User"),
                                  isActive: controller.selectedRole == "User",
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          controller.filteredUsers.isNotEmpty
                              ? ListView.separated(
                                  physics: const NeverScrollableScrollPhysics(),
                                  shrinkWrap: true,
                                  itemBuilder: (_, index) {
                                    UserModel user =
                                        controller.filteredUsers[index];
                                    return ListTile(
                                      shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadiusGeometry.circular(30),
                                      ),
                                      title: Text(user.name.toUpperCase()),
                                      subtitle: Text(user.email.toLowerCase(),style: TextStyle(color: Colors.white),),
                                      leading: CircleAvatar(
                                        backgroundColor: Colors.black,
                                        child: Text(
                                          "${index + 1}",
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ),
                                      tileColor: user.role == "Admin"
                                          ? Colors.green
                                          : Colors.blueAccent,
                                    );
                                  },
                                  separatorBuilder: (_, index) {
                                    return SizedBox(height: 10);
                                  },
                                  itemCount: controller.filteredUsers.length,
                                )
                              : Center(
                                  child: Container(
                                    alignment: Alignment.center,
                                    width: MediaQuery.of(context).size.width,
                                    height: 120,
                                    decoration: BoxDecoration(
                                      color: Colors.black,
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(10.0),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Text(
                                            "No Users Found",
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 30,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),
                  );
          },
        ),
      ),
    );
  }
}
