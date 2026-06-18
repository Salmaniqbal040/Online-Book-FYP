import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/base_controller.dart';
import 'package:flutter/widgets.dart';
import '../../models/order_model.dart';

class AdminOrderHistoryController extends GetxController {
  List<OrderModel> allOrders = [];
  bool isLoading = false;
  BaseController _baseController = BaseController(Get.context, () {});
  @override
  void onReady() {
    super.onReady();
    fetchOrders();
  }
  /// ✅ FETCH ALL ORDERS
  Future<void> fetchOrders() async {
    try {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _baseController.showProgress();
      });

      final snapshot = await FirebaseFirestore.instance
          .collection('orders')
          .orderBy('createdAt', descending: true)
          .get();

      allOrders = snapshot.docs
          .map((doc) => OrderModel.fromJson(doc.data()))
          .toList();

      _baseController.hideProgress();

      update();
    } catch (e) {
      debugPrint("Fetch Orders Error: $e");
    }
  }

  /// 🔄 REFRESH ORDERS
  Future<void> refreshOrders() async {
    print('object');
    await fetchOrders();
  }

  /// 🗑 DELETE ORDER (optional but useful for admin)
  Future<void> showDeleteDialog(String orderId) async {
    bool? confirm = await Get.dialog<bool>(
      AlertDialog(
        title: const Text('Delete Order'),
        content: const Text(
          'Are you sure you want to delete this order?',
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Get.back(result: true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await deleteOrder(orderId);

      Get.snackbar(
        'Success',
        'Order deleted successfully',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
  Future<void> deleteOrder(String orderId) async {
    try {
      await FirebaseFirestore.instance
          .collection('orders')
          .doc(orderId)
          .delete();

      allOrders.removeWhere((order) => order.id == orderId);
      update();
    } catch (e) {
      debugPrint("Delete Order Error: $e");
    }
  }

  /// 🔁 UPDATE ORDER STATUS (optional admin feature)
  Future<void> updateOrderStatus(String orderId, String status) async {
    try {
      await FirebaseFirestore.instance
          .collection('orders')
          .doc(orderId)
          .update({
        'status': status,
      });

      int index = allOrders.indexWhere((o) => o.id == orderId);
      if (index != -1) {
        allOrders[index].status = status;
      }

      update();
    } catch (e) {
      debugPrint("Update Status Error: $e");
    }
  }
}