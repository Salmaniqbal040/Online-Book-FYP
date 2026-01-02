import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

import '../../models/category_model.dart';

class AdminHomeScreenController extends GetxController {


  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<CategoryModel> categories = [];
  bool isLoading = true;

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
  }

  Future<void> fetchCategories() async {
    try {
      QuerySnapshot snapshot =
      await _firestore.collection(CategoryModel.tableName).get();

      categories = snapshot.docs
          .map((doc) =>
          CategoryModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
print('>>>>>>>>>>>>>>>>${categories.asMap().entries.first.value}');
      isLoading = false;
      update();
    } catch (e) {
      isLoading = false;
      update();
      print(e.toString());
    }
  }
}
