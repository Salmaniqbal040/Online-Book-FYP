import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/models/book_model.dart';

class FavouriteScreenController extends GetxController {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final uid = FirebaseAuth.instance.currentUser!.uid;
  List<BookModel>? favouriteBooks = [];
  bool isLoading = false;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    fetchFavouriteBooks();
  }

  Future<void> fetchFavouriteBooks() async {
    // final snapshot = await
    _firestore
        .collection('books')
        .where('likedBy', arrayContains: uid).snapshots().listen((snapshot) {
      favouriteBooks =
          snapshot.docs.map((doc) => BookModel.fromJson(doc.data())).toList();
      print('id>>>>>>>>>$uid');

      print('books>>>>>>>>$favouriteBooks');
      update();
    });

    //  favouriteBooks = snapshot.docs.map((doc)=> BookModel.fromJson(doc.data())).toList();
  }

  Future<void> toggleLike(String? bookId) async {

    await FirebaseFirestore.instance
        .collection(BookModel.tableName)
        .doc(bookId)
        .update({
      'likedBy':
           FieldValue.arrayRemove([uid]),
    });
    update();
  }
}
