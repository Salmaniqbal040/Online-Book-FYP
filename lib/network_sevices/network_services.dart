import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';


import '../models/user_model.dart';

class NetworkServices {
  static Future<void> updateUser(UserModel userModel) async {
    await FirebaseFirestore.instance
        .collection(UserModel.tabelName)
        .doc(userModel.uid)
        .set(userModel.toJson(), SetOptions(merge: true));
  }

  static Future<void> updateUserFromMap(Map<String, dynamic> data) async {
    FirebaseFirestore.instance
        .collection(UserModel.tabelName)
        .doc(data["id"])
        .set(data, SetOptions(merge: true));
  }

  //******************************************************************************
  static Future<String?> uploadUserImage(String imageType, String path) async {
    //******************************************************************************

    try {
      var uid = FirebaseAuth.instance.currentUser?.uid ?? "";
      return await uploadImage("users/$uid/image/$imageType", path);
    } on Exception catch (e) {
      print(e.toString());
      return null;
    }
  }

//******************************************************************************
  static Future<String> uploadImage(String uid, String path) async {
    //*****************************************************************************
    Reference reference = FirebaseStorage.instance.ref().child(uid);
    UploadTask uploadTask = reference.putFile(File(path));
    TaskSnapshot snapshot = await uploadTask;
    var url = await snapshot.ref.getDownloadURL();
    print(url);
    return url;
  }

  static Future deleteFile(String url) async {
    if ((url.isEmpty ?? true) || !url.contains("firebasestorage")) {
      return;
    }

    try {
      print("start deleting $url");

      Reference photoRef = FirebaseStorage.instance.refFromURL(url);
      print(photoRef.fullPath);
      // if (!photoRef.fullPath.isNotEmpty) {
      print("deleting $url");
      await photoRef.delete();
      // }
    } on Exception {
      // TODO
    }
  }

  static Future<UserModel?> getUserData() async {
    var uid = FirebaseAuth.instance.currentUser?.uid ?? "";
    if (uid.isEmpty) {
      return null;
    }
    var snapshot = await FirebaseFirestore.instance
        .collection(UserModel.tabelName)
        .doc(uid)
        .get();
    return UserModel.fromJson(snapshot.data() ?? {});
  }

  static loginWithEmailAndAPassword(String email, String password) async {
    await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
  }
  // static Future<UserModel?> signupUser(UserModel userModel) async {
  //   //******************************************************************************
  //
  //   try {
  //     var authUser = await FirebaseAuth.instance.createUserWithEmailAndPassword(
  //         email: userModel.email!, password: userModel.password!);
  //     userModel.uid = authUser.user?.uid ?? "";
  //
  //     await NetworkServices.updateUser(userModel);
  //   } on FirebaseAuthException catch (e) {
  //     print(e.message);
  //
  //     return null;
  //   }
  //   return null;
  // }
  static Future<UserModel> getUserDetailById(String uid) {
    return FirebaseFirestore.instance
        .collection(UserModel.tabelName)
        .doc(uid)
        .get()
        .then((value) => UserModel.fromJson(value.data() ?? {}));
  }

  static Future<void> socialLogin(UserCredential user) async {
    var userModel = await NetworkServices.getUserData();
    print(userModel);
    late UserModel newUser;
    if (userModel != null) {
      newUser = userModel;
    }
    if (userModel == null ) {
      var userMap = {
        'email': user.user?.email,
        'user_name': (user.user?.displayName ?? "").isNotEmpty
            ? user.user?.displayName
            : (user.user?.email ?? "").split("@")[0],
        'id': user.user?.uid,
      };
      await NetworkServices.updateUserFromMap(userMap);
      newUser = UserModel.fromJson(userMap);
    }
    //UserBaseController.updateUser(newUser);
  }

}