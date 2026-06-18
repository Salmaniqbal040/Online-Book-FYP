import 'dart:io';

import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:online_book_shop_fyp/models/book_model.dart';
import 'package:online_book_shop_fyp/models/subcategory_model.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/category_model.dart';
import '../../utils/base_controller.dart';
import '../admin_navigation_screen/admin_navigation_screen.dart';

class AddBookScreenController extends GetxController {
  //////////******************* Image Selected ***********************////////////////
  File? image;
  Rx<File?> image1 = Rx<File?>(null);
  final supabase = Supabase.instance.client;
  String? networkImage;

  void pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: source);
    if (pickedImage != null) {
      image = File(pickedImage.path);
      update();
      Get.back();
    } else {
      Get.dialog(
        AlertDialog(title: Text('Error!'), content: Text('No Image Selected.')),
      );
      // Get.back();
    }
  }

  void showDialoge() async {
    Get.defaultDialog(
      title: 'Pick Image',
      content: Column(
        children: [
          GestureDetector(
            onTap: () {
              pickImage(ImageSource.camera);

            },
            child: Text('Camera'),
          ),
          SizedBox(height: 10),
          GestureDetector(
            onTap: () {
              pickImage(ImageSource.gallery);

            },
            child: Text('Gallery'),
          ),
        ],
      ),
    );
  }

  Future<String> uploadImage() async {

    /// 🔥 If admin picked local image
    if (image != null) {

      try {

        final fileName =
            '${DateTime.now().millisecondsSinceEpoch}.jpg';

        await supabase.storage
            .from('images')
            .upload(fileName, image!);

        String imageUrl = supabase.storage
            .from('images')
            .getPublicUrl(fileName);

        return imageUrl;

      } catch (e) {

        Get.dialog(
          AlertDialog(
            title: Text('Error!'),
            content: Text(e.toString()),
          ),
        );

        return "";
      }
    }

    /// 🔥 If API image exists
    if (networkImage != null &&
        networkImage!.isNotEmpty) {

      return networkImage!;
    }

    /// 🔥 No image at all
    return "";
  }


  @override
void dispose() {
    image = null;
  }

  @override
  void onInit() {
    super.onInit();
    fetchCategories();
    bookNameController.text = Get.arguments?['title'] ?? '';

  }


   //////////******************* Get Categories ***********************////////////////

  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  List<CategoryModel> categories = [];
  CategoryModel? selectedCategory;
  bool isLoading = true;

  Future<void> fetchCategories() async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(CategoryModel.tableName)
          .get();

      categories = snapshot.docs
          .map(
            (doc) => CategoryModel.fromJson(doc.data() as Map<String, dynamic>),
          )
          .toList();

      if (categories.isNotEmpty) {
        selectedCategory = categories.first; // default selected
      }

      isLoading = false;
      update();
    } catch (e) {
      isLoading = false;
      update();
      print('Error: $e');
    }
  }

  String? selectCat;

  void onCategoryChanged(CategoryModel? value) {
    selectedCategory = value;
    selectCat = selectedCategory?.id;
    if (selectCat != null) {
      fetchSubCategories(selectCat!);
    }

    update();
  }

  //////////******************* Get Sub Categories ***********************////////////////

  List<SubCategoryModel> subcategories = [];
  SubCategoryModel? selectedSubCategory;
  bool isSubLoading = true;

  Future<void> fetchSubCategories(String? selectedCate) async {
    try {
      QuerySnapshot snapshot = await _firestore
          .collection(SubCategoryModel.tableName)
          .where('categoryId', isEqualTo: selectedCate)
          .get();

      subcategories = snapshot.docs
          .map(
            (doc) =>
                SubCategoryModel.fromJson(doc.data() as Map<String, dynamic>),
          )
          .toList();

      if (subcategories.isNotEmpty) {
        selectedSubCategory ??= subcategories.first;
        selectSubCat = selectedSubCategory!.id;
      } else {
        selectedSubCategory = null;
        selectSubCat = null;
      }

      isSubLoading = false;
      update();
    } catch (e) {
      isSubLoading = false;
      update();
      print('Error: $e');
    }
  }

  String? selectSubCat;

  void onSubCategoryChanged(SubCategoryModel? value) {
    selectedSubCategory = value;

    selectSubCat = value?.id;

    print('Selected SubCategory ID: $selectSubCat');

    update();
  }


  ///////////////////********* Upload Data Firebase ***************//////////////////

  var bookNameController = TextEditingController();
  var bookAuthController = TextEditingController();
  var  priceController = TextEditingController();
  var stockController = TextEditingController();
  var descriptionController = TextEditingController();

  final BaseController _baseController = BaseController(Get.context, () {});

  void addBook() async {
    var name = bookNameController.text.trim();
    var bookAuth = bookAuthController.text.trim();
    var price = priceController.text.trim();
    var stock = stockController.text.trim();
    var description = descriptionController.text.trim();

    if (name.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_NAME',
      );
      return;
    }
    if (bookAuth.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_AUTHOR_NAME',
      );
      return;
    }
    if (price.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_PRICE',
      );
      return;
    }
    if (stock.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_STOCK',
      );
      return;
    }
    if (description.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_DESCRIPTION',
      );
      return;
    }
    var imageUrl = await uploadImage();
    if (imageUrl.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'SELECT_IMAGE',
      );
      return;
    }
    try {
      _baseController.showProgress();
      GenerateID id = GenerateID();
      String docId = id.generateFirestoreId();

      double bookPrice = double.tryParse(price) ?? 0.0;
      int bookStock = int.tryParse(stock) ?? 0;

      BookModel bookModel = BookModel()
        ..id = docId
        ..image = imageUrl
      ..author = bookAuth
      ..categoryId = selectCat
      ..subCategoryId = selectSubCat
      ..description = description
      ..name = name
      ..price = bookPrice
      ..stock =bookStock;

    await  FirebaseFirestore.instance
          .collection(BookModel.tableName)
          .doc(docId)
          .set(bookModel.toJson());
      _baseController.hideProgress();
      Get.snackbar(
        'Success',
        'Book Added Successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      Get.offAll(() => AdminNavigationScreen());
      bookNameController.clear();
      bookAuthController.clear();
      priceController.clear();
      stockController.clear();
      descriptionController.clear();
      selectSubCat =null;
      selectCat =null;
      image = null;


    } catch (e) {

      _baseController.hideProgress();
      showOkAlertDialog(
          context: Get.context!,
          title: 'ERROR',
          message: e.toString());
      debugPrint(e.toString());
    }
  }
}
