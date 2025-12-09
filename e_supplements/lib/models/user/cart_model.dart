import 'package:e_supplements/models/admin/products_model.dart';

class CartModel {
  final String productId;
  final ProductsModel productsModel;
  final String userName;
  final String userId;
  final String userEmail;
  CartModel({
    required this.productId,
    required this.productsModel,
    required this.userId,
    required this.userEmail,
    required this.userName,
  });
  factory CartModel.fromJson(Map<String, dynamic> json, String productId) {
    return CartModel(
      productId: productId,
      productsModel: ProductsModel.fromJson(json['productsModel'], productId),
      userEmail: json['userEmail'],
      userId: json['userId'],
      userName: json['userName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "productId": productId,
      "productsModel": productsModel.toJson(),
      "userEmail": userEmail,
      "userName": userName,
      "userId": userId,
    };
  }
}
