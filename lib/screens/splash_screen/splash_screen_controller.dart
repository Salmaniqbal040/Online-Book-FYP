import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/login_screen/login_screen.dart';

class SplashScreenController extends GetxController {
  @override
  void onInit() {
    gotoHome();
    super.onInit();
  }

  gotoHome()async{
    // Future.delayed(const Duration(seconds: 4), () {
    //   Get.offAll(() =>  LoginScreen());
    // });
    await Future.delayed(Duration(seconds: 3));
    Get.offAll(()=> LoginScreen());
  }
}