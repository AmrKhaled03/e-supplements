import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:e_supplements/models/admin/products_model.dart';
import 'package:e_supplements/models/user/cart_model.dart';
import 'package:flutter/rendering.dart';

class FirebaseServices {
  FirebaseFirestore firebaseFirestore = FirebaseFirestore.instance;
  Future<QuerySnapshot<Map<String, dynamic>>> read({
    required String collection,
  }) async {
    return await firebaseFirestore.collection(collection).get();
  }

  Future<QuerySnapshot<Map<String, dynamic>>> readOne({
    required String collection,
    required String userId,
  }) async {
    return await firebaseFirestore
        .collection(collection)
        .where('userId', isEqualTo: userId)
        .get();
  }

  Future<String> create({
    required String collection,
    required Map<String, dynamic> data,
  }) async {
    assert(collection.isNotEmpty, "Collection path must not be empty");
    DocumentReference docRef = await firebaseFirestore
        .collection(collection)
        .add(data);
    return docRef.id;
  }

  Future<void> delete({required String collection, required String id}) async {
    assert(id.isNotEmpty, "Document ID cannot be empty");
    await firebaseFirestore.collection(collection).doc(id).delete();
  }

  Future<void> update({
    required String collection,
    required Map<String, dynamic> data,
    required String id,
  }) async {
    await firebaseFirestore.collection(collection).doc(id).update(data);
  }

  Future<List<CartModel>> getCart() async {
    try {
      QuerySnapshot response = await read(collection: "cart");
      List<QueryDocumentSnapshot<Object?>> documents = response.docs;
      List<CartModel> cart = documents.map((document) {
        String cartId = document.id;
        CartModel cartModel = CartModel.fromJson(
          document.data() as Map<String, dynamic>,
          cartId,
        );
        return cartModel;
      }).toList();
      return cart;
    } catch (e) {
      debugPrint(e.toString());
      return [];
    }
  }

  Future<List<CartModel>> getCartUser({required String userId}) async {
    try {
      QuerySnapshot response = await readOne(
        collection: "cart",
        userId: userId,
      );
      List<QueryDocumentSnapshot<Object?>> documents = response.docs;
      List<CartModel> cart = documents.map((document) {
        String cartId = document.id;
        CartModel cartModel = CartModel.fromJson(
          document.data() as Map<String, dynamic>,
          cartId,
        );
        return cartModel;
      }).toList();
      return cart;
    } catch (e) {
      debugPrint(e.toString());
      return [];
    }
  }

  Future<String> insertCart({
    required ProductsModel productsModel,
    required String userName,
    required String userEmail,
    required String userId,
  }) async {
    try {
      DocumentReference docRef = FirebaseFirestore.instance
          .collection("cart")
          .doc();
      CartModel cartModel = CartModel(
        productId: docRef.id,
        productsModel: productsModel,
        userId: userId,
        userEmail: userEmail,
        userName: userName,
      );
      String cartId = await create(
        collection: "cart",
        data: cartModel.toJson(),
      );
      return cartId;
    } catch (e) {
      debugPrint(e.toString());
      throw Exception("Failed to insert cart");
    }
  }

  Future<List<ProductsModel>> getProducts() async {
    try {
      QuerySnapshot response = await read(collection: "products");
      List<QueryDocumentSnapshot<Object?>> documents = response.docs;
      List<ProductsModel> products = documents.map((document) {
        String productId = document.id;
        ProductsModel productsModel = ProductsModel.fromJson(
          document.data() as Map<String, dynamic>,
          productId,
        );
        return productsModel;
      }).toList();
      return products;
    } catch (e) {
      debugPrint(e.toString());
      return [];
    }
  }

  Future<String> insertProduct({
    required String title,
    required double price,
    required int quantity,
    required String img,
    required String category,
  }) async {
    try {
      DocumentReference docRef = FirebaseFirestore.instance
          .collection("products")
          .doc();
      ProductsModel productsModel = ProductsModel(
        id: docRef.id,
        img: img,
        price: price,
        quantity: quantity,
        title: title,
        category: category,
      );
      String productId = await create(
        collection: "products",
        data: productsModel.toJson(),
      );
      return productId;
    } catch (e) {
      debugPrint(e.toString());
      throw Exception("Failed to insert product");
    }
  }

  Future<void> updateProduct({
    required String id,
    required String title,
    required int quantity,
    required String category,
    required double price,
  }) async {
    try {
      Map<String, dynamic> updatedData = {
        "title": title,
        "quantity": quantity,
        "price": price,
        "category": category,
      };
      await update(collection: "products", data: updatedData, id: id);
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<void> deleteProduct({required String id}) async {
    try {
      await delete(collection: "products", id: id);
    } catch (e) {
      throw Exception('Error deleting product: $e');
    }
  }

  Future<void> deleteCart({required String id}) async {
    try {
      await delete(collection: "cart", id: id);
    } catch (e) {
      throw Exception('Error deleting cart: $e');
    }
  }
}
