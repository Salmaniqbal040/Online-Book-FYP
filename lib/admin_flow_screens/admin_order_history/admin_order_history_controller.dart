import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../models/order_model.dart';

class AdminOrderHistoryController extends GetxController {
  List<OrderModel> allOrders = [];
  bool isLoading = false;
  @override
  void onInit() {
    super.onInit();

    fetchOrders();
  }
  /// ✅ FETCH ALL ORDERS
  Future<void> fetchOrders() async {
    try {
      isLoading = true;
      update();

      final snapshot = await FirebaseFirestore.instance
          .collection('orders')
          .orderBy('createdAt', descending: true)
          .get();

      allOrders = snapshot.docs
          .map(
            (doc) => OrderModel.fromJson(doc.data()),
      )
          .toList();

    } catch (e) {
      debugPrint("Fetch Orders Error: $e");
    } finally {
      isLoading = false;
      update();
    }
  }

  /// 🔄 REFRESH ORDERS
  Future<void> refreshOrders() async {
    await fetchOrders();
  }

  /// 🗑 DELETE ORDER (optional but useful for admin)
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