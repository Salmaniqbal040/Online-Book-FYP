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
import '../favourite_screen/favourite_screen_controller.dart';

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
  String userId = FirebaseAuth.instance.currentUser!.uid;

  // void onToggle() {
  //   isTapped(!isTapped.value);
  // }
  Future<void> toggleLike() async {
    try {
      bool newValue = !isTapped.value;
      isTapped.value = newValue; // UI update instantly

      await FirebaseFirestore.instance
          .collection(BookModel.tableName)
          .doc(bookId)
          .update({
            'likedBy': newValue
                ? FieldValue.arrayUnion([userId])
                : FieldValue.arrayRemove([userId]),
          });
      final favController = Get.find<FavouriteScreenController>();

      favController.update();
      update();
      print('liked>>>>>$userId');
      update();
    } catch (e) {
      debugPrint(e.toString());
    }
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
        isTapped.value = book?.likedBy?.contains(userId) ?? false;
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
            .update({'quantity': FieldValue.increment(count)});
      } else {
        // ➕ New cart item
        final cartItemModel = CartItemModel()
          ..id = GenerateID().generateFirestoreId()
          ..userId = userID
          ..bookId = bookId
          ..name = book?.name
          ..image = book?.image
          ..price = book?.price;



        await FirebaseFirestore.instance
            .collection(CartItemModel.tableName)
            .doc(cartItemModel.id)
            .set(cartItemModel.toJson());
      }

      _baseController.hideProgress();
      Get.find<CartScreenController>().refreshCart();
      Get.snackbar(
        "Success",
        "Book added to cart",
      );
     await Get.offAll(()=> NavigationScreen());
      update();
    } catch (e) {
      _baseController.hideProgress();
      update();
      debugPrint(e.toString());
    }
  }
}
