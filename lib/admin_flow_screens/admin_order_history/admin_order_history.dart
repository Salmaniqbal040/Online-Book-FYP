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
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
               Opacity(opacity: 0,child: const Icon(Icons.arrow_back_ios)),

                Text(
                  'Order History',
                  style: TextStyle(
                    color: AppColors.NEWOFF,
                    fontSize: 24,
                    fontFamily: AppFonts.INTER_Medium,
                  ),
                ),
                GestureDetector(
                //  onTap: ()=> _controller.refreshOrders(),
                    child: Icon(Icons.refresh,color: AppColors.NEWOFF,)),
              ],
            ),
            SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _controller.allOrders.length,
                itemBuilder: (context, index) {

                  final order = _controller.allOrders[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 15),
                    padding: const EdgeInsets.all(15),

                    decoration: BoxDecoration(
                      color: AppColors.DEEP_BLUE,
                      borderRadius: BorderRadius.circular(15),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// USER INFO
                        Row(
                          children: [

                            CircleAvatar(
                              radius: 25,
                              backgroundColor: AppColors.BROWN,
                              child: Icon(
                                Icons.person,
                                color: Colors.white,
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    order.userName ?? 'Unknown User',
                                    style: TextStyle(
                                      color: AppColors.NEWOFF,
                                      fontSize: 18,
                                      fontFamily: AppFonts.INTER_BOLD,
                                    ),
                                  ),

                                  Text(
                                    order.userEmail ?? '',
                                    style: TextStyle(
                                      color: Colors.grey.shade300,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            //
                            // GestureDetector(
                            //   onTap: ()=> _controller.showDeleteDialog(orderId),
                            //   child: Container(
                            //     padding: const EdgeInsets.symmetric(
                            //       horizontal: 10,
                            //       vertical: 5,
                            //     ),
                            //
                            //     decoration: BoxDecoration(
                            //       color: Colors.redAccent.withOpacity(0.5),
                            //       borderRadius: BorderRadius.circular(20),
                            //     ),
                            //
                            //     child: Text(
                            //       'Cancelled'.toUpperCase(),
                            //       style: TextStyle(
                            //         color: Colors.white,
                            //         fontWeight: FontWeight.bold,
                            //       ),
                            //     ),
                            //   ),
                            // ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        /// TOTAL
                        Row(
                          mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                          children: [

                            Text(
                              'Books: ${order.items.length}',
                              style: TextStyle(
                                color: AppColors.CREAM,
                                fontSize: 15,
                              ),
                            ),

                            Text(
                              'Rs ${order.totalAmount}',
                              style: TextStyle(
                                color: Colors.greenAccent,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 10),

                        /// STATUS
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),

                          decoration: BoxDecoration(
                            color: Colors.orange.withOpacity(0.2),
                            borderRadius: BorderRadius.circular(20),
                          ),

                          child: Text(
                            order.status.toUpperCase(),
                            style: TextStyle(
                              color: Colors.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        /// BOOKS
                        Column(
                          children: order.items.map((item) {

                            return Container(
                              margin: const EdgeInsets.only(bottom: 10),
                              padding: const EdgeInsets.all(10),

                              decoration: BoxDecoration(
                                color: AppColors.BACKGROUNDCOLOR,
                                borderRadius: BorderRadius.circular(12),
                              ),


                              child: Row(
                                children: [

                                  ClipRRect(
                                    borderRadius:
                                    BorderRadius.circular(8),

                                    child: Image.network(
                                      item.image ?? '',
                                      height: 65,
                                      width: 65,
                                      fit: BoxFit.cover,
                                    ),
                                  ),

                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [

                                        Text(
                                          item.name ?? '',
                                          style: TextStyle(
                                            color: AppColors.NEWOFF,
                                            fontSize: 15,
                                          ),
                                        ),

                                        const SizedBox(height: 4),

                                        Text(
                                          'Quantity: ${item.quantity}',
                                          style: TextStyle(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  Text(
                                    'Rs ${item.price}',
                                    style: TextStyle(
                                      color: Colors.greenAccent,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 10),

                        Align(
                          alignment: Alignment.centerRight,
                          child: Text(
                            DateFormat(
                              'dd MMM yyyy - hh:mm a',
                            ).format(order.createdAt!.toDate()),

                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
