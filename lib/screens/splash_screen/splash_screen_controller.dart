import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/cart_screen/cart_screen_controller.dart';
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
final cart = Get.put(CartScreenController());

      await userController.getUser();
      await cart.fetchUserCart();
      Get.offAll(()=> NavigationScreen());

    } else{


      Get.offAll(()=> LoginScreen());
    }


  }
}