class ProductsModel {
  final String id;
  String title;
  double price;
  String img;
  int quantity;
  String category;

  ProductsModel({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
    required this.img,
    required this.category,
  });

  factory ProductsModel.fromJson(Map<String, dynamic> json, String productId) {
    return ProductsModel(
      id: productId,
      title: json['title'] ?? "",
      img: json['img'] ?? "",
      price: (json['price'] ?? 0).toDouble(),
      quantity: (json['quantity'] ?? 0).toInt(),
      category: json['category'] ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "title": title,
      "price": price,
      "quantity": quantity,
      "category": category,
      "img": img,
    };
  }

  void updateProduct({
    required String title,
    required String category,
    required int quantity,
    required double price,
  }) {
    this.title = title;
    this.category = category;
    this.price = price;
    this.quantity = quantity;
  }
}
