import 'package:cloud_firestore/cloud_firestore.dart';

class CartItemModel {

  static const tableName = 'cart';

  String? id;
  String? bookId;
  String? userId;
  String? name;
  String? image;
  double? price;
  int quantity = 1;
  Timestamp? addedAt;

  CartItemModel({
    this.id,
    this.bookId,
    this.userId,
    this.name,
    this.image,
    this.price,
     this.quantity = 1,
    this.addedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'bookId': bookId,
      'userId': userId,
      'name': name,
      'image': image,
      'price': price,
      'quantity': quantity,
      'addedAt': FieldValue.serverTimestamp(),
    };
  }

  CartItemModel.fromJson(Map<String, dynamic> json) {
    bookId = json['bookId'];
    userId = json['userId'];
    name = json['name'];
    image = json['image'];
    price = (json['price'] ?? 0).toDouble();
    quantity = json['quantity'] ?? 1;
    addedAt = json['addedAt'];
  }
}