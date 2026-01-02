import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/models/subcategory_model.dart';

class FindBooksScreenController extends GetxController {
  final String categoryId;
  FindBooksScreenController({required this.categoryId});
  List<SubCategoryModel> subcategories = [];
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  bool isLoading = true;


  @override
  void onInit() {
    super.onInit();
    fetchCategories(categoryId);
  }

  Future<void> fetchCategories(String categoryId) async {
    try {
      QuerySnapshot snapshot =
      await _firestore.collection(SubCategoryModel.tableName).where('categoryId', isEqualTo: categoryId).get();

      subcategories = snapshot.docs
          .map((doc) =>
          SubCategoryModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      print('>>>>>>>>>>>>>>>>${subcategories.length}');
      isLoading = false;
      update();
    } catch (e) {
      isLoading = false;
      update();
      print(e.toString());
    }
  }













  final List<Map<String, dynamic>> allBooks = [
    {"name": "Health Sciences "},
    {"name": "Architecture"},
    {"name": "Arts"},
    {"name": "Business Administration"},
    {"name": "Computing Science and Engineering"},
    {"name": "Dentistry"},
    {"name": "Education"},
    {"name": "Engineering and Petroleum"},
    {"name": "Law"},
    {"name": "Life Sciences",},
    {"name": "Medicine",},
    {"name": "Pharmacy",},
    {"name": "Public Health",},
    {"name": "Science",},




  ];
  Rx<List<Map<String, dynamic>>> foundBooks =
  Rx<List<Map<String, dynamic>>>([]);

  // @override
  // void onInit() {
  //   super.onInit();
  //   foundBooks.value = allBooks;
  // }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
  void filterBook(String bookName) {
    List<Map<String, dynamic>> results = [];
    if (bookName.isEmpty) {
      results = allBooks;

    } else {
      results = allBooks
          .where((element) => element["name"]
          .toString()
          .toLowerCase()
          .contains(bookName.toLowerCase()))
          .toList();
    }
    foundBooks.value = results;
  }
}