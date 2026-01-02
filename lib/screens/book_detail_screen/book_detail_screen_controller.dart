import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/models/cart_model.dart';
import 'package:online_book_shop_fyp/screens/navigation_screen/navigation_screen.dart';

import '../../models/book_model.dart';
import '../../utils/base_controller.dart';
import '../../utils/constants.dart';
import '../cart_screen/cart_screen.dart';
import '../cart_screen/cart_screen_controller.dart';

class BookDetailScreenController extends GetxController {

  int count = 1;

  void increment() {
    count++;
    update();
  }

  void decrement() {
    if (count > 1) {
      count--;
      update();
    }
  }

  final String? bookId;

  BookDetailScreenController({required this.bookId});

  RxBool isTapped = false.obs;

  void onToggle() {
    isTapped(!isTapped.value);
  }

  bool isLoading = true;

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final BaseController _baseController = BaseController(Get.context, () {});

  BookModel? book;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchBook();
    print('iddd>>>>>>>>>>>>>>>>>>${bookId}');
  }

  Future<void> fetchBook() async {
    try {
      final DocumentSnapshot snapshot = await _firestore
          .collection(BookModel.tableName)
          .doc(bookId)
          .get();

      if (snapshot.exists) {
        book = BookModel.fromJson(snapshot.data() as Map<String, dynamic>);
      }
      print('>>>>>>>>>>>>>>>>>>${book!.name}');
      print('>>>>>>>>>>>>>>>>>>${book!.id}');

      isLoading = false;
      update();
    } catch (e) {
      isLoading = false;
      update();
      debugPrint(e.toString());
    }
  }


  Future<void> addToCart() async {

    String userID = FirebaseAuth.instance.currentUser!.uid;
    try {
      _baseController.showProgress();
      final cartQuery = await FirebaseFirestore.instance
          .collection(CartItemModel.tableName)
          .where('userId', isEqualTo: userID)
          .where('bookId', isEqualTo: bookId)
          .get();

      if (cartQuery.docs.isNotEmpty) {
        // 🔁 Book already in cart → increase quantity
        final docId = cartQuery.docs.first.id;

        await FirebaseFirestore.instance
            .collection(CartItemModel.tableName)
            .doc(docId)
            .update({
          'quantity': FieldValue.increment(count),
        });
      } else {
        // ➕ New cart item
        final cartItemModel = CartItemModel()
          ..id = GenerateID().generateFirestoreId()
          ..userId = userID
          ..bookId = bookId
          ..quantity = count;

        await FirebaseFirestore.instance
            .collection(CartItemModel.tableName)
            .doc(cartItemModel.id)
            .set(cartItemModel.toJson());
      }

      _baseController.hideProgress();
      Get.find<CartScreenController>().refreshCart();
      Get.back();
      update();
    } catch (e) {
      _baseController.hideProgress();
      update();
      debugPrint(e.toString());
    }
  }
}
