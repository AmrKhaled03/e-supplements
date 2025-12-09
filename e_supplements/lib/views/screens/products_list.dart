import 'package:e_supplements/constant/app_strings.dart';
import 'package:e_supplements/controllers/products_controller.dart';
import 'package:e_supplements/models/admin/products_model.dart';
import 'package:e_supplements/views/widgets/appbar_widget.dart';
import 'package:e_supplements/views/widgets/loading_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProductsList extends GetWidget {
  const ProductsList({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppbarWidget(title: "Products"),
        body: GetBuilder<ProductsController>(
          builder: (controller) {
            return controller.isLoading
                ? LoadingWidget()
                : Padding(
                    padding: EdgeInsets.all(20),
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          controller.products.isEmpty
                              ? Center(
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
                                            "No Products Found",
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
                                )
                              : GridView.builder(
                                  shrinkWrap: true,
                                  physics: NeverScrollableScrollPhysics(),
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        mainAxisSpacing: 10,
                                        crossAxisSpacing: 10,
                                        childAspectRatio: 0.7,
                                      ),
                                  itemBuilder: (_, index) {
                                    ProductsModel product =
                                        controller.products[index];
                                    return Container(
                                      height: 200,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.shade300,
                                            blurRadius: 5,
                                            offset: Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          product.img.isEmpty
                                              ? CircleAvatar(
                                                  child: Icon(Icons.camera),
                                                )
                                              : Expanded(
                                                  child: Hero(
                                                    tag: product.id,
                                                    child: ClipRRect(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            30,
                                                          ),
                                                      child: Image.network(
                                                        product.img,
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                          const SizedBox(height: 10),
                                          Padding(
                                            padding: const EdgeInsets.all(5.0),
                                            child: Text(
                                              product.title.toUpperCase(),
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 20,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          const SizedBox(height: 10),

                                          Padding(
                                            padding: const EdgeInsets.all(10.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.blueAccent,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: IconButton(
                                                    onPressed: () {
                                                      controller.showEditDialog(
                                                        product,
                                                      );
                                                    },
                                                    icon: Icon(
                                                      Icons.edit,
                                                      color: Colors.white,
                                                      size: 20,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 10),
                                                Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.green,
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: IconButton(
                                                    onPressed: () {
                                                      Get.toNamed(
                                                        AppStrings
                                                            .productDetailsRoute,
                                                        arguments: product,
                                                      );
                                                    },
                                                    icon: Icon(
                                                      Icons.remove_red_eye,
                                                      color: Colors.white,
                                                      size: 20,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                  itemCount: controller.products.length,
                                ),
                        ],
                      ),
                    ),
                  );
          },
        ),
        floatingActionButton: FloatingActionButton(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          backgroundColor: Colors.black,
          onPressed: () {
            openBottomSheet(context);
          },
          child: const Icon(Icons.add, color: Colors.white, size: 25),
        ),
      ),
    );
  }

  void openBottomSheet(BuildContext context, {ProductsModel? product}) {
    final controller = Get.find<ProductsController>();
    controller.product = product;

    if (product != null) {
      controller.titleController.text = product.title;
      controller.priceController.text = product.price.toString();
      controller.quantityController.text = product.quantity.toString();
      controller.categoryController.text = product.category;
    } else {
      controller.clearData();
      controller.product = null;
    }
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Text(
                  "Add Product",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                InkWell(
                  onTap: () {
                    controller.pickImage();
                  },
                  child: CircleAvatar(
                    backgroundColor: Colors.grey,
                    radius: 50,
                    child: (product != null && product.img.isNotEmpty)
                        ? ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(50),
                            child: Image.network(product.img.toString()),
                          )
                        : Icon(Icons.camera_alt, size: 50, color: Colors.black),
                  ),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: controller.titleController,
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
                      borderSide: BorderSide(color: Colors.blueAccent),
                    ),
                    hintText: "Enter Title",
                    suffixIcon: Icon(Icons.title, color: Colors.black),
                    labelText: "Title",
                    labelStyle: TextStyle(color: Colors.black),
                  ),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: controller.priceController,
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
                      borderSide: BorderSide(color: Colors.blueAccent),
                    ),
                    hintText: "Enter Price",
                    suffixIcon: Icon(Icons.price_change, color: Colors.black),
                    labelText: "Price",
                    labelStyle: TextStyle(color: Colors.black),
                  ),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: controller.quantityController,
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
                      borderSide: BorderSide(color: Colors.blueAccent),
                    ),
                    hintText: "Enter Quantity",
                    suffixIcon: Icon(
                      Icons.production_quantity_limits,
                      color: Colors.black,
                    ),
                    labelText: "Quantity",
                    labelStyle: TextStyle(color: Colors.black),
                  ),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: controller.categoryController,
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
                      borderSide: BorderSide(color: Colors.blueAccent),
                    ),
                    hintText: "Enter Category",
                    suffixIcon: Icon(Icons.category, color: Colors.black),
                    labelText: "Category",
                    labelStyle: TextStyle(color: Colors.black),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: TextButton(
                    style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.green),
                    ),
                    onPressed: () {
                      controller.addProduct();
                    },
                    child: Text(
                      "Add Product",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
