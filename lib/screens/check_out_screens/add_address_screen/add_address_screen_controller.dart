import 'package:adaptive_dialog/adaptive_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/models/user_model.dart';
import 'package:online_book_shop_fyp/network_sevices/network_services.dart';
import 'package:online_book_shop_fyp/screens/check_out_screens/address_screen/address_screen.dart';
import 'package:online_book_shop_fyp/utils/user_controller.dart';
import 'package:uuid/uuid.dart';

import '../../../utils/base_controller.dart';
import '../../../utils/constants.dart';
import '../shipping_screen/shipping_screen.dart';

class AddAddressScreenController extends GetxController {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  String userId = FirebaseAuth.instance.currentUser!.uid;
  final BaseController _baseController = BaseController(Get.context, () {});
  final UserController userController = Get.put(UserController());

  final titleController = TextEditingController();
  final blockController = TextEditingController();
  final streetNumberController = TextEditingController();
  final avenueController = TextEditingController();
  final houseController = TextEditingController();
  final floorController = TextEditingController();
  final flatController = TextEditingController();
  final phoneNumberController = TextEditingController();
  final descriptionController = TextEditingController();

  void saveAddress() async {
    var title = titleController.text.trim();
    var block = blockController.text.trim();
    var street = streetNumberController.text.trim();
    var avenue = avenueController.text.trim();
    var house = houseController.text.trim();
    var floor = floorController.text.trim();
    var flat = flatController.text.trim();
    var phone = phoneNumberController.text.trim();
    var des = descriptionController.text.trim();

    if (title.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_TITLE',
      );
      return;
    }

    if (block.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_BLOCK',
      );
      return;
    }

    if (house.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_HOUSE',
      );
      return;
    }
    if (floor.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_TITLE',
      );
      return;
    }
    if (phone.isEmpty) {
      showOkAlertDialog(
        context: Get.context!,
        title: 'ERROR',
        message: 'ENTER_PHONE_NUMBER',
      );
      return;
    }

    try {
      _baseController.showProgress();
      String addressId = const Uuid().v4();
      UserAddress address = UserAddress()
        ..id = addressId
        ..title = title
        ..block = block
        ..streetName = street
        ..avenue = avenue
        ..houseBuilding = house
        ..floor = floor
        ..apartmentFlat = flat
        ..phoneNumber = phone
        ..extraDescription = des;

      // UserModel userModel = UserModel();
      //
      // userModel.address ??= [];
      // userModel.address!.add(address);

      await FirebaseFirestore.instance
          .collection(UserModel.tabelName)
          .doc(userId)
          .update({
            'address': FieldValue.arrayUnion([address.toJson()]),
          });
      userController.user?.address ??= [];
      userController.user?.address!.add(address);
      userController.update();

      _baseController.hideProgress();

      update();
      Get.back(result: true);
    } catch (e) {


      debugPrint(e.toString());
    }
  }
}
