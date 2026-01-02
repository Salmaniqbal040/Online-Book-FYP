import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileScreenController extends GetxController {

  final GlobalKey<ScaffoldState> scaffoldkey = GlobalKey<ScaffoldState>();


  Rx<int> selectedIndex = Rx(0);

  void selectIndex(int index) {
    selectedIndex.value = index;
  }

}
  // RxBool isActiveSelected = false.obs;
  // RxBool isPendingSelected = true.obs;
  // RxBool isCancelSelected = true.obs;
  //
  //
  // void selectActive() {
  //   isActiveSelected.value = true;
  //   isPendingSelected.value = false;
  //   isCancelSelected.value = false;
  // }
  //
  // void selectPending() {
  //   isActiveSelected.value = false;
  //   isPendingSelected.value = true;
  //   isCancelSelected.value = false;
  //
  // }
  // void selectCancel() {
  //   isActiveSelected.value = false;
  //   isPendingSelected.value = false;
  //   isCancelSelected.value = true;
  //
  // }
