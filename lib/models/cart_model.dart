import 'package:cloud_firestore/cloud_firestore.dart';

class CartItemModel {
  static const tableName = 'cart';

  String? id; // cart item id
  String? userId;
  String? bookId;

  int quantity = 1;
  Timestamp? addedAt;

  CartItemModel({
    this.id,
    this.userId,
    this.bookId,

    this.quantity = 1,
    this.addedAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'bookId': bookId,
      'quantity': quantity,
      'addedAt': FieldValue.serverTimestamp(),
    };
  }

  CartItemModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['userId'];
    bookId = json['bookId'];
    quantity = json['quantity'] ?? 1;
    addedAt = json['addedAt'];
  }
}
