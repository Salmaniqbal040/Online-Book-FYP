import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/check_out_screens/shipping_screen/shipping_screen.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

import '../../network_sevices/stripe_services.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_Single_child.dart';
import 'cart_screen_controller.dart';

class CartScreen extends StatelessWidget {
  CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _controller = Get.put(CartScreenController());
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 25),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),
                  GetBuilder<CartScreenController>(
                    builder: (controller) {
                      if (controller.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (controller.books.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,

                            children: [
                              Center(child: SvgPicture.asset(AppAssets.CART_BIG_ICON)),
                            ],
                          ),
                        );
                      }
                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: controller.books.length,
                        itemBuilder: (context, index) {
                          final book = controller.books[index];
                          final cart = controller.cartItems[index];

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                (book.image ?? '').isEmpty
                                    ? Image.asset(
                                        AppAssets.BOOK_IMAGE,
                                        fit: BoxFit.cover,
                                        height: 100,
                                      )
                                    : SizedBox(
                                  height: 100,
                                      width: 70,
                                      child: ClipRRect(
                                          borderRadius: BorderRadius.circular(4),
                                          child: Image.network(
                                            book.image ?? '',
                                            height: 100,

                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                    ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        book.name ?? 'No Title',
                                        style: const TextStyle(
                                          color: AppColors.CREAM,
                                          fontFamily: AppFonts.INTER_Medium,
                                          fontSize: 16,
                                        ),
                                      ),

                                      const SizedBox(height: 12),

                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          /// Quantity Controller
                                          Container(
                                            padding: const EdgeInsets.all(4),
                                            // height: 30,
                                            width: 100,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: AppColors.DEEP_BLUE,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                GestureDetector(
                                                  onTap: () => controller
                                                      .decrement(index),
                                                  child: Icon(
                                                    Icons.remove,
                                                    color: Color(0xffB6C2C9),
                                                    size: 16,
                                                  ),
                                                ),
                                                Text(
                                                  cart.quantity.toString(),
                                                  style: const TextStyle(
                                                    color: AppColors.CREAM,
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () => controller
                                                      .increment(index),
                                                  child: Icon(
                                                    Icons.add_rounded,
                                                    color: Color(0xffB6C2C9),
                                                    size: 16,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          /// Price & Delete
                                          Row(
                                            children: [
                                              Text(
                                                '\$${book.price}',
                                                style: TextStyle(
                                                  color: AppColors.NEWOFF,
                                                  fontSize: 12,
                                                  fontFamily:
                                                      AppFonts.INTER_Medium,
                                                ),
                                              ),
                                              const SizedBox(width: 15),
                                              GestureDetector(
                                                onTap: () {
                                                  Get.defaultDialog(
                                                    title: 'Remove Item',
                                                    middleText:
                                                        'Do you want to remove this book from cart?',
                                                    textConfirm: 'Yes',
                                                    textCancel: 'No',
                                                    onConfirm: () {
                                                      Get.back();
                                                      controller.removeFromCart(
                                                        index,
                                                      );
                                                    },
                                                  );
                                                },
                                                child: SvgPicture.asset(
                                                  AppAssets.DELETE_ICON,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),

            if (_controller.books.isNotEmpty)
              CustomBigButton(
                text: 'Checkout',
                onTap: () async {

                  print('object>>>>>>>>>>>${_controller.books.length}');
                 final ids = _controller.cartItems.map((e) => e.bookId!).toList();
                  print('object>>>>>>>>>>>${ids}');
                  Get.to(()=> ShippingScreen(ids: ids,));


                } ,
              ),
            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }
}
