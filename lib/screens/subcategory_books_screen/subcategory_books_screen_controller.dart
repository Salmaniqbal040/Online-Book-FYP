

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../models/book_model.dart';

class SubcategoryBooksScreenController extends GetxController {

  final String? subCatId;
  SubcategoryBooksScreenController({required this.subCatId});


  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  var isLoading = true;

  @override
  void onInit() {
    super.onInit();
    print('oninit>>>>>>>>>>>$subCatId');
    fetchBooks(subCatId);
  }
  List<BookModel> books = [];


  Future<void> fetchBooks(String? subCatId) async {
    try {
      QuerySnapshot snapshot =
      await _firestore.collection(BookModel.tableName).where('subCategoryId',isEqualTo: subCatId).get();
      books = snapshot.docs.map((doc) =>
          BookModel.fromJson(doc.data() as Map<String, dynamic>)).toList();

      print('bookss>>>>>>>>>>>>${books.length}');
      print('Id>>>>>>>>>>>>$subCatId');

      isLoading = false;
      update();
    } catch (e) {
      isLoading = false;
      update();
      debugPrint(e.toString());
    }
  }

}