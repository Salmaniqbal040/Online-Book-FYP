import 'package:cloud_firestore/cloud_firestore.dart';

class BookModel {
  static const tableName = 'books';

  String? id;
  String? name;
  String? description;
  String? image;
  String? author;
  double? price;
  double? rating;
  String? categoryId;
  String? subCategoryId;
  List<String>? likedBy;
  int? stock;

  Timestamp? createdAt;

  BookModel();

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['description'] = description;
    data['image'] = image;
    data['author'] = author;
    data['price'] = price;
    data['categoryId'] = categoryId;
    data['subCategoryId'] = subCategoryId;
    data['likedBy'] = likedBy ?? [];
    data['stock'] = stock;

    data['createdAt'] = createdAt ?? FieldValue.serverTimestamp();
    return data;
  }

  BookModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    image = json['image'];
    author = json['author'];
    price = (json['price'] ?? 0).toDouble();
    rating = (json['rating'] ?? 0).toDouble();
    categoryId = json['categoryId'];
    subCategoryId = json['subCategoryId'];
    likedBy = json['likedBy'] != null
        ? List<String>.from(json['likedBy'])
        : [];
    stock = json['stock'];

    createdAt = json['createdAt'];
  }
}
