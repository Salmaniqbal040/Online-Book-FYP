import 'dart:io';

import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:online_book_shop_fyp/models/user_model.dart';
import 'package:online_book_shop_fyp/network_sevices/network_services.dart';
import 'package:online_book_shop_fyp/screens/navigation_screen/navigation_screen.dart';
import 'package:online_book_shop_fyp/utils/base_controller.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../home_screen/home_screen.dart';

class SignUpScreenController extends GetxController {
  var userNameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();

  final BaseController _baseController = BaseController(Get.context, () {});

  File? image;
  final supabase = Supabase.instance.client;

  // void pickImage() async {
  //   final picker = ImagePicker();
  //   final pickedImage = await picker.pickImage(source: ImageSource.camera);
  //   if (pickedImage != null) {
  //     image = File(pickedImage.path);
  //     update();
  //   } else {
  //     Get.dialog(
  //       AlertDialog(title: Text('Error!'), content: Text('No Image Selected.')),
  //     );
  //   }
  // }
  void pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedImage = await picker.pickImage(source: source);
    if (pickedImage != null) {
      image = File(pickedImage.path);
      update();
      // Get.back();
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
              Get.back();
            },
            child: Text(
              'Camera',
              style: TextStyle(fontFamily: AppFonts.INTER_Medium, fontSize: 16),
            ),
          ),
          SizedBox(height: 8),
          Divider(color: Colors.black12),
          SizedBox(height: 8),
          GestureDetector(
            onTap: () {
              pickImage(ImageSource.gallery);
              Get.back();
            },
            child: Text(
              'Gallery',
              style: TextStyle(fontFamily: AppFonts.INTER_Medium, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  Future<String> uploadImage() async {
    if (image == null) {
      return "";
    } else {
      try {
        final fileName =
            '${DateTime.now().millisecondsSinceEpoch.toString()}.jpg';
        await supabase.storage.from('images').upload(fileName, image!);
        String imageUrl = supabase.storage
            .from('images')
            .getPublicUrl(fileName);
        print('-------------------------->>>>>>>>>>>>>>>>>>>>>>>>>$imageUrl');
        return imageUrl;
      } catch (e) {
        Get.dialog(
          AlertDialog(title: Text('Error!'), content: Text(e.toString())),
        );
        return "";
      }
    }
  }

  void signUp() async {
    var userName = userNameController.text.trim();
    var email = emailController.text.trim();
    var password = passwordController.text.trim();

    if (email.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_EMAIL',
      );
      return;
    }
    if (!GetUtils.isEmail(email)) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'INVALID_EMAIL',
      );
      return;
    }
    if (password.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'PASSWORD_REQUIRED',
      );
      return;
    }
    if (image == null) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'SELECT_IMAGE',
      );
      return;
    }

    try {
      _baseController.showProgress();
      //await  NetworkServices.signupUser(userModel);
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      String uid = userCredential.user!.uid;
      String imageF = await uploadImage();
      UserModel userModel = UserModel()
        ..email = email
        ..userName = userName
        ..uid = uid
        ..image = imageF
      ..role = 'user';
      await FirebaseFirestore.instance
          .collection(UserModel.tabelName)
          .doc(uid)
          .set(userModel.toJson());

      _baseController.hideProgress();
      Get.offAll(() => NavigationScreen());

      emailController.clear();
      userNameController.clear();
      passwordController.clear();
      image = null;
      update();
    } catch (e) {
      _baseController.hideProgress();
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: e.toString(),
      );
      debugPrint(e.toString());
    }
  }
}
