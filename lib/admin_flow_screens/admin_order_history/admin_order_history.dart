import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:online_book_shop_fyp/widgets/book_details.dart';

import '../../utils/constants.dart';
import 'admin_order_history_controller.dart';

class AdminOrderHistory extends StatelessWidget {
   AdminOrderHistory({super.key});


  final _controller = Get.put(AdminOrderHistoryController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Column(
          children: [
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              //  const Icon(Icons.arrow_back_ios),

                Text(
                  'Order History',
                  style: TextStyle(
                    color: AppColors.NEWOFF,
                    fontSize: 24,
                    fontFamily: AppFonts.INTER_Medium,
                  ),
                ),
              //  Opacity(opacity: 0, child: Icon(Icons.arrow_back_ios)),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                  itemCount: _controller.allOrders.length,
                  itemBuilder: ( context, index){
                final order = _controller.allOrders[index];
final item = order.items.first;
                return BookDetails(
                  isquantity: true,
                name: item.name,
                  imageUrl: item.image,
                  price: item.price.toString(),
                  quantity: item.quantity.toString(),
                  id: item.bookId,

                );
              }),
            )
          ],
        ),
      ),
    );
  }
}
