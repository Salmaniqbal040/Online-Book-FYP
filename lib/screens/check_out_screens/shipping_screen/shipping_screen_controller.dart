

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/models/book_model.dart';
import 'package:online_book_shop_fyp/models/user_model.dart';

import '../../../utils/user_controller.dart';

class ShippingScreenController extends GetxController{
 ShippingScreenController({required this.ids});

 List<String> ids = [];
  List<BookModel> books = [];
  double total = 0;
 String? userId = FirebaseAuth.instance.currentUser!.uid;

 final userController = Get.find<UserController>();
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchBooks();
  }


 Future<void> fetchBooks() async {
   books.clear();



   if (ids.isEmpty) return;

   final snapshot = await FirebaseFirestore.instance
       .collection(BookModel.tableName)
       .where(FieldPath.documentId, whereIn: ids)
       .get();

   books = snapshot.docs
       .map((doc) => BookModel.fromJson(doc.data()))
       .toList();
   totalAmount();
   update();
 }
  void totalAmount(){

    total = books.fold(
      0,
          (sum, book) => sum + (book.price ?? 0),
    );
    print('????????????????${userController.user!.address?.length ?? 0}');
    print('????????????????$userId');
    print('????????????????$total');


  }
}