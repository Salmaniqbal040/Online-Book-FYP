import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/models/book_model.dart';
import 'package:online_book_shop_fyp/screens/cart_screen/cart_screen_controller.dart';

import '../../../models/cart_model.dart';
import '../../../models/order_model.dart';
import '../../../utils/base_controller.dart';
import '../../../utils/user_controller.dart';
import '../order_place_screen/order_place_screen.dart';

class ShippingScreenController extends GetxController {
  ShippingScreenController( {required this.cartItems});


  List<BookModel> books = [];
  List<CartItemModel> cartItems = [];
  double total = 0;
  String? userId = FirebaseAuth.instance.currentUser!.uid;
  final  _baseController = BaseController(Get.context, () {});
  final userController = Get.find<UserController>();
  final cartsList = Get.find<CartScreenController>();


  void showLoader() {
    _baseController.showProgress();
  }

  void hideLoader() {
    _baseController.hideProgress();
  }
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchBooks();
  }

  int getQuantity(String bookId) {
    final item = cartItems.firstWhere((e) => e.bookId == bookId);

    return item.quantity;
  }

  Future<void> fetchBooks() async {
    books.clear();

    List<String> ids =
    cartItems.map((e) => e.bookId!).toList();

    if (ids.isEmpty) return;

    final snapshot = await FirebaseFirestore.instance
        .collection(BookModel.tableName)
        .where(FieldPath.documentId, whereIn: ids)
        .get();

    books = snapshot.docs.map((doc) => BookModel.fromJson(doc.data())).toList();
    totalAmount();
    update();
  }

  void totalAmount() {
    total = 0;

    for (var book in books) {
      int qty = getQuantity(book.id!);

      total += (book.price ?? 0) * qty;
    }

    update();
  }

  void orderPlace() async {
    try {
      _baseController.showProgress();

      // Generate Reference Number
      String referenceNumber = "REF${DateTime.now().millisecondsSinceEpoch}";

      OrderModel orderModel = OrderModel(
        userId: userId,
        referenceNumber: referenceNumber,
        items: books.map((book) {
          return OrderItemModel(
            bookId: book.id,
            name: book.name,
            image: book.image,
            price: book.price,
            quantity: getQuantity(book.id!),
          );
        }).toList(),
        totalAmount: total,
        status: 'pending',
      );

      DocumentReference docRef = FirebaseFirestore.instance
          .collection(OrderModel.tableName)
          .doc();

      orderModel.id = docRef.id;

      await docRef.set(orderModel.toJson());
      for (var item in cartItems) {
        await FirebaseFirestore.instance
            .collection(CartItemModel.tableName)
            .doc(item.id)
            .delete();
      }

      update();
      cartsList.fetchUserCart();
      _baseController.hideProgress();

      Get.off(() => const OrderPlaceScreen());
    } catch (e) {
      _baseController.hideProgress();

      Get.snackbar("Error", e.toString());

      debugPrint(e.toString());
    }
  }
  Future<void> fetchAddresses() async {
    // firestore fetch code
    update();
  }
}
