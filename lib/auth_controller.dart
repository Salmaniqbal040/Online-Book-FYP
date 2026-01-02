import 'package:get/get.dart';

class AuthController extends GetxController {
  String role = 'user'; // default

  void setRole(String newRole) {
    role = newRole;
    update();
  }

  bool get isAdmin => role == 'admin';
}