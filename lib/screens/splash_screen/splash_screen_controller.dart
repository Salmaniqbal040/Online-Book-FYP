import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/login_screen/login_screen.dart';

import '../../utils/user_controller.dart';
import '../navigation_screen/navigation_screen.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    gotoHome();
    super.onInit();
  }
  User? user = FirebaseAuth.instance.currentUser;

 void gotoHome()async{

    await Future.delayed(Duration(seconds: 3));
    if(user != null){
      final userController = Get.put(UserController());

      await userController.getUser();
      Get.offAll(()=> NavigationScreen());

    } else{


      Get.offAll(()=> LoginScreen());
    }


  }
}