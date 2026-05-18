import 'package:get/get.dart';
import 'package:online_book_shop_fyp/network_sevices/network_services.dart';

import '../models/user_model.dart';

class UserController extends GetxController {

  UserModel? user;
  @override
  void onInit() {
    super.onInit();
    getUser();
  }
  Future<void> getUser() async {


    user = await NetworkServices.getUserData();
   print('user>>>>>${ user?.address?.map((item)=> item.phoneNumber )}');

    update();
  }
}