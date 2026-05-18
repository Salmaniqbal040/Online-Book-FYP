import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../../models/order_model.dart';
import '../../models/user_model.dart';
import '../../network_sevices/network_services.dart';
import '../../utils/user_controller.dart';

class ProfileScreenController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldkey =
  GlobalKey<ScaffoldState>();

  final UserController userController =
  Get.find<UserController>();

  Rx<int> selectedIndex = 0.obs;

  bool isLoadingOrders = false;

  List<OrderModel> allOrders = [];

  List<OrderModel> filteredOrders = [];

  @override
  void onInit() {
    super.onInit();

    fetchOrders();
  }

  void selectIndex(int index) {
    selectedIndex.value = index;

    filterOrders();
  }

  Future<void> fetchOrders() async {
    try {
      isLoadingOrders = true;
      update();

      String uid =
          FirebaseAuth.instance.currentUser?.uid ?? "";

      final snapshot = await FirebaseFirestore.instance
          .collection('orders')
          .where('userId', isEqualTo: uid)
          .orderBy('createdAt', descending: true)
          .get();

      allOrders = snapshot.docs
          .map(
            (doc) => OrderModel.fromJson(doc.data()),
      )
          .toList();

      filterOrders();

      isLoadingOrders = false;
      update();
    } catch (e) {
      isLoadingOrders = false;
      update();

      debugPrint("Fetch Orders Error: $e");
    }
  }

  void filterOrders() {
    /// 0 = Active
    /// 1 = Pending
    /// 2 = Cancel

    if (selectedIndex.value == 0) {
      filteredOrders = allOrders
          .where(
            (order) =>
        order.status.toLowerCase() == "active",
      )
          .toList();
    } else if (selectedIndex.value == 1) {
      filteredOrders = allOrders
          .where(
            (order) =>
        order.status.toLowerCase() == "pending",
      )
          .toList();
    } else {
      filteredOrders = allOrders
          .where(
            (order) =>
        order.status.toLowerCase() == "cancel",
      )
          .toList();
    }

    update();
  }

  Future<void> cancelOrder(String orderId) async {
    try {
      await FirebaseFirestore.instance
          .collection('orders')
          .doc(orderId)
          .update({
        "status": "cancel",
      });

      int index = allOrders.indexWhere(
            (e) => e.id == orderId,
      );

      if (index != -1) {
        allOrders[index].status = "cancel";
      }

      filterOrders();

      Get.snackbar(
        "Success",
        "Order cancelled successfully",
      );
    } catch (e) {
      debugPrint("Cancel Order Error: $e");
    }
  }

  // UserModel? get user => userController.user;
}