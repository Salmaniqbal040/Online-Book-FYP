import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/book_model.dart';

class AdminBooksDetailsController extends GetxController {
   final String? categoryId;
   AdminBooksDetailsController({required this.categoryId});

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var isLoading = true;

  @override
  void onInit() {
    super.onInit();
    fetchBooks(categoryId);
  }
  List<BookModel> books = [];


  Future<void> fetchBooks(String? catId) async {
    try {
      QuerySnapshot snapshot =
      await _firestore.collection(BookModel.tableName).where('categoryId',isEqualTo: catId).get();
      books = snapshot.docs.map((doc) =>
          BookModel.fromJson(doc.data() as Map<String, dynamic>)).toList();

      isLoading = false;
      update();
    } catch (e) {
      isLoading = false;
      update();
      debugPrint(e.toString());
    }
  }
}