import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/models/cart_model.dart';

import '../../models/book_model.dart';

class CartScreenController extends GetxController {
  bool isLoading = true;

  List<CartItemModel> cartItems = [];
  List<BookModel> books = [];
  List<String> ids = [];

  final String userId = FirebaseAuth.instance.currentUser!.uid;

  @override
  void onInit() {
    super.onInit();
    fetchUserCart();
  }

  Future<void> fetchUserCart() async {
    try {

      cartItems.clear();
      books.clear();
      final snapshot = await FirebaseFirestore.instance
          .collection(CartItemModel.tableName)
          .where('userId', isEqualTo: userId)
          .get();

      cartItems = snapshot.docs.map((doc) {
        final item = CartItemModel.fromJson(doc.data());

        item.id = doc.id;

        return item;
      }).toList();
      await fetchBooks();

      isLoading = false;
      update();
    } catch (e) {
      isLoading = false;
      update();
      debugPrint(e.toString());
    }
  }

  Future<void> fetchBooks() async {
    books.clear();

    ids = cartItems.map((e) => e.bookId!).toList();

    if (ids.isEmpty) {
      update(); // IMPORTANT
      return;
    }

    final snapshot = await FirebaseFirestore.instance
        .collection(BookModel.tableName)
        .where(FieldPath.documentId, whereIn: ids)
        .get();

    books = snapshot.docs
        .map((doc) => BookModel.fromJson(doc.data()))
        .toList();


    update();
  }

  /// ➕ Increase quantity
  Future<void> increment(int index) async {
    cartItems[index].quantity++;

    await FirebaseFirestore.instance
        .collection(CartItemModel.tableName)
        .doc(cartItems[index].id)
        .update({'quantity': cartItems[index].quantity});

    update();
  }

  /// ➖ Decrease quantity
  Future<void> decrement(int index) async {
    if (cartItems[index].quantity > 1) {
      cartItems[index].quantity--;

      await FirebaseFirestore.instance
          .collection(CartItemModel.tableName)
          .doc(cartItems[index].id)
          .update({'quantity': cartItems[index].quantity});
      print('deeeeeeee>>>>>>>>>>>>>>>${cartItems[index].quantity}');

      update();
    }
  }


  Future<void> removeFromCart(int index) async {
    try {
      final cartId = cartItems[index].id;
      final bookId = cartItems[index].bookId;

      await FirebaseFirestore.instance
          .collection(CartItemModel.tableName)
          .doc(cartId)
          .delete();

      cartItems.removeAt(index);

      books.removeWhere((book) => book.id == bookId);
print('remove Book????????????${books.length}');
      update();
    } catch (e) {
      debugPrint('Remove cart error: $e');
    }
  }
  Future<void> refreshCart() async {
    isLoading = true;
    update();
    await fetchUserCart();
  }
}

