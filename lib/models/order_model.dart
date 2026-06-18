import 'package:cloud_firestore/cloud_firestore.dart';

class OrderModel {
  static const tableName = 'orders';

  String? id;
  String? userId;
  String? referenceNumber;
  List<OrderItemModel> items;
  String? userName;
  String? userEmail;
  double totalAmount;
  String status; // pending, confirmed, shipped, delivered, cancelled
  Timestamp? createdAt;

  OrderModel({
    this.id,
    this.userId,
    required this.items,
    this.userName,
    this.userEmail,
    this.referenceNumber,
    required this.totalAmount,
    this.status = 'pending',
    this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'referenceNumber': referenceNumber,
      'items': items.map((e) => e.toJson()).toList(),
      'totalAmount': totalAmount,
      'userName': userName,
      'userEmail': userEmail,
      'status': status,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  OrderModel.fromJson(Map<String, dynamic> json)
    : items = (json['items'] as List)
          .map((e) => OrderItemModel.fromJson(e))
          .toList(),
      totalAmount = (json['totalAmount'] ?? 0).toDouble(),
      status = json['status'] ?? 'pending' {
    id = json['id'];
    userName = json['userName'];
    userEmail = json['userEmail'];
    userId = json['userId'];
    referenceNumber = json['referenceNumber'];
    createdAt = json['createdAt'];
  }
}

class OrderItemModel {
  String? bookId;
  String? name;
  String? image;
  double? price;
  int quantity = 1;

  OrderItemModel({
    this.bookId,
    this.name,
    this.image,
    this.price,
    this.quantity = 1,
  });

  Map<String, dynamic> toJson() {
    return {
      'bookId': bookId,
      'name': name,
      'image': image,
      'price': price,
      'quantity': quantity,
    };
  }

  OrderItemModel.fromJson(Map<String, dynamic> json) {
    bookId = json['bookId'];
    name = json['name'];
    image = json['image'];
    price = (json['price'] ?? 0).toDouble();
    quantity = json['quantity'] ?? 1;
  }
}
