import 'dart:io';

import 'package:e_supplements/constant/app_strings.dart';
import 'package:e_supplements/models/admin/products_model.dart';
import 'package:e_supplements/models/api/firebase_services.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class ProductsController extends GetxController {
  List<ProductsModel> products = [];
  FirebaseServices firebaseServices = FirebaseServices();
  TextEditingController titleController = TextEditingController();
  TextEditingController priceController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  TextEditingController categoryController = TextEditingController();
  File? selectedImage;
  final ImagePicker picker = ImagePicker();
  String uploadedImageUrl = "";
  ProductsModel? product;
  bool isLoading = false;
  void clearData() {
    titleController.clear();
    priceController.clear();
    quantityController.clear();
    categoryController.clear();
    uploadedImageUrl = "";
    selectedImage = null;
  }

  Future<void> getProducts() async {
    List<ProductsModel> allProducts = await firebaseServices.getProducts();
    products.assignAll(allProducts);
    update();
  }

  Future<void> pickImage() async {
    try {
      final XFile? image = await picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        selectedImage = File(image.path);

        String? imageUrl = await uploadImageToSupabase(selectedImage!);
        if (imageUrl != null) {
          if (product == null) {
            uploadedImageUrl = imageUrl;
          } else {
            product!.img = imageUrl;
          }
          Fluttertoast.showToast(
            msg: "Image Selected  !",
            toastLength: Toast.LENGTH_SHORT,
            gravity: ToastGravity.TOP,
            backgroundColor: Colors.green,
          );
          update();
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  Future<String?> uploadImageToSupabase(File image) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.png';
      final storageResponse = await Supabase.instance.client.storage
          .from('products_images')
          .upload(fileName, image);

      if (storageResponse.contains('error')) {
        debugPrint('Upload error: $storageResponse');
        return '';
      }
      final imageUrl = Supabase.instance.client.storage
          .from('products_images')
          .getPublicUrl(fileName);

      return imageUrl;
    } catch (e) {
      debugPrint("Error uploading image: $e");
      return null;
    }
  }

  Future<void> addProduct() async {
    isLoading = true;
    update();
    try {
      if (titleController.text.isEmpty ||
          priceController.text.isEmpty ||
          quantityController.text.isEmpty ||
          categoryController.text.isEmpty ||
          selectedImage == null) {
        Get.snackbar("Error", "All fields must be filled out");
        return;
      }
      String productId = await firebaseServices.insertProduct(
        title: titleController.text.trim(),
        price: double.parse(priceController.text.trim()),
        quantity: int.parse(quantityController.text.trim()),
        img: uploadedImageUrl,
        category: categoryController.text.trim(),
      );
      ProductsModel newProduct = ProductsModel(
        id: productId,
        title: titleController.text.trim(),
        price: double.parse(priceController.text.trim()),
        quantity: int.parse(quantityController.text.trim()),
        img: uploadedImageUrl,
        category: categoryController.text.trim(),
      );
      products.add(newProduct);
      clearData();
      Fluttertoast.showToast(
        msg: "Product Is Added Successfully !",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
      );
      Get.back();
      update();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> showEditDialog(ProductsModel product) async {
    titleController.text = product.title;
    quantityController.text = product.quantity.toString();
    priceController.text = product.price.toString();

    categoryController.text = product.category;

    return Get.defaultDialog(
      title: "Edit Product",
      content: Column(
        children: [
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: "Product Title"),
          ),
          const SizedBox(height: 5),
          TextField(
            controller: priceController,
            decoration: const InputDecoration(labelText: "Product Price"),
          ),
          const SizedBox(height: 5),
          TextField(
            controller: quantityController,
            decoration: const InputDecoration(labelText: "Product Quantity"),
          ),
          const SizedBox(height: 5),
          TextField(
            controller: categoryController,
            decoration: const InputDecoration(labelText: "Product Category"),
          ),
        ],
      ),
      onConfirm: () async {
        Get.back();
        await showConfirmationDialog(product.id);
      },
      onCancel: () {
        Get.back();
      },
      textConfirm: "Save",
      textCancel: "Cancel",
    );
  }

  Future<void> showConfirmationDialog(String productId) async {
    return Get.defaultDialog(
      title: "Confirm Update",
      middleText: "Are you sure you want to update this product's information?",
      onConfirm: () async {
        Get.offNamed(AppStrings.productsRoute);
        await updateProduct(id: productId);
      },
      onCancel: () {
        Get.back();
      },
      textConfirm: "Yes",
      textCancel: "No",
    );
  }

  Future<void> updateProduct({required String id}) async {
    isLoading = true;
    update();
    try {
      await firebaseServices.updateProduct(
        id: id,
        title: titleController.text.trim(),
        price: double.parse(priceController.text.trim()),
        quantity: int.parse(quantityController.text.trim()),
        category: categoryController.text.trim(),
      );
      ProductsModel product = products.firstWhere(
        (product) => product.id == id,
      );
      product.updateProduct(
        title: titleController.text.trim(),
        category: categoryController.text.trim(),
        quantity: int.parse(quantityController.text.trim()),
        price: double.parse(priceController.text.trim()),
      );
      Fluttertoast.showToast(
        msg: "Product Is Updated Successfully !",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
      );
      update();
      Get.back();
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      update();
    }
  }

  Future<void> deleteProduct({required String id}) async {
    isLoading = true;
    update();
    try {
      await firebaseServices.deleteProduct(id: id);
      products.removeWhere((product) => product.id == id);
      Fluttertoast.showToast(
        msg: "Product Is Deleted Successfully !",
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.green,
      );
      Get.back();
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
    getProducts();
    super.onInit();
  }
}
