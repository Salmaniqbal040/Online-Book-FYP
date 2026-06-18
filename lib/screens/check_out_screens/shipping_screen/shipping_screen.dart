import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/models/book_model.dart';
import 'package:online_book_shop_fyp/screens/check_out_screens/shipping_screen/shipping_screen_controller.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/book_details.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

import '../../../models/cart_model.dart';
import '../../../network_sevices/stripe_services.dart' show StripeService;
import '../add_address_screen/add_address_screen.dart';
import '../address_screen/address_screen.dart';
import '../order_place_screen/order_place_screen.dart';
import '../payment_screen/payment_screen.dart';

class ShippingScreen extends StatelessWidget {
  ShippingScreen({super.key,  required this.cartItems});

  Rx<bool> isTapped = Rx(false);

  final List<CartItemModel> cartItems;

  @override
  Widget build(BuildContext context) {
    final ShippingScreenController _controller = Get.put(
      ShippingScreenController( cartItems: cartItems),
    );
    return GetBuilder<ShippingScreenController>(builder: (_controller){

      return Scaffold(
        backgroundColor: AppColors.BACKGROUNDCOLOR,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(left: 23, right: 23, bottom: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 28),
                Row(
                  children: [
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: const Icon(
                        Icons.arrow_back_ios,
                        color: AppColors.DEEP_BLUE,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Checkout',
                      style: TextStyle(
                        color: AppColors.NEWOFF,
                        fontSize: 24,
                        fontFamily: AppFonts.INTER_Medium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            isTapped.value = !isTapped.value;
                          },
                          child: Obx(() {
                            final isSelected = isTapped.value;
                            return Container(
                              color: AppColors.DEEP_BLUE,
                              child: Padding(
                                padding: const EdgeInsets.only(
                                  left: 16,
                                  right: 13,
                                  top: 13,
                                  bottom: 16,
                                ),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          isSelected
                                              ? 'Less cart details'
                                              : 'Show cart details',
                                          style: const TextStyle(
                                            color: AppColors.CREAM,
                                            fontSize: 16,
                                          ),
                                        ),
                                        // const Spacer(),
                                        Row(
                                          children: [
                                            Text(
                                              '\$${_controller.total.toString()}',
                                              style: TextStyle(
                                                color: AppColors.CREAM,
                                                fontSize: 16,
                                                fontFamily:
                                                AppFonts.INTER_REGULAR,
                                              ),
                                            ),
                                            const SizedBox(width: 5),
                                            isSelected
                                                ? SvgPicture.asset(
                                              AppAssets.UPPER_ARROW,
                                              color: AppColors.NEWOFF,
                                            )
                                                : SvgPicture.asset(
                                              AppAssets.ARROW_DOWN_ICON,
                                              color: AppColors.NEWOFF,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    isSelected
                                        ? ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: _controller.books.length,
                                      itemBuilder: (context, index) {
                                        final book =
                                        _controller.books[index];
                                        return BookDetails(
                                          isShow: false,
                                          name: book.name,
                                          author: book.author,
                                          imageUrl: book.image,
                                          price: book.price.toString(),
                                          isquantity: true,
                                          quantity: _controller
                                              .getQuantity(book.id!)
                                              .toString(),
                                        );
                                      },
                                    )
                                        : const SizedBox.shrink(),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                        const SizedBox(height: 18),
                        Padding(
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          child: Row(
                            children: [
                              const Text(
                                'Delivery',
                                style: TextStyle(
                                  color: AppColors.CREAM,
                                  fontSize: 16,
                                  fontFamily: AppFonts.INTER_Medium,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 10,
                            right: 10,
                            top: 18,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Select Address',
                                style: TextStyle(
                                  color: AppColors.CREAM,
                                  fontSize: 13,
                                ),
                              ),
                              // InkWell(
                              //   onTap: () {
                              //     (_controller
                              //         .userController
                              //         .user
                              //         ?.address
                              //         ?.isNotEmpty ??
                              //         false)
                              //         ? Get.to(() => const AddressScreen())
                              //         : Get.to(() => const AddAddressScreen());
                              //   },
                              //   child: SvgPicture.asset(
                              //     AppAssets.MORE_ARROW,
                              //     color: AppColors.CREAM,
                              //   ),
                              // ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),
                        (_controller.userController.user?.address?.isNotEmpty ??
                            false)
                            ? Container(
                          width: double.infinity,

                          //height: 112,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: AppColors.DEEP_BLUE,
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(
                              top: 19,
                              left: 20,
                              bottom: 20,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  _controller
                                      .userController
                                      .user
                                      ?.address
                                      ?.first
                                      .title ??
                                      "No Title",
                                  style: TextStyle(
                                    color: AppColors.CREAM,
                                    fontSize: 12,
                                    fontFamily: AppFonts.INTER_REGULAR,
                                  ),
                                ),
                                SizedBox(height: 6),
                                Text(
                                  _controller
                                      .userController
                                      .user
                                      ?.address
                                      ?.first
                                      .phoneNumber ??
                                      "No Phone Number",
                                  style: TextStyle(
                                    color: AppColors.NEWOFF,
                                    fontSize: 14,
                                    fontFamily: AppFonts.INTER_Medium,
                                  ),
                                ),
                                SizedBox(height: 6),

                                RichText(
                                  text: TextSpan(
                                    children: [
                                      TextSpan(
                                        text:
                                        _controller
                                            .userController
                                            .user
                                            ?.address
                                            ?.first
                                            .block ??
                                            "No Phone Number",
                                        style: TextStyle(
                                          color: AppColors.NEWOFF,
                                          fontSize: 14,
                                          fontFamily: AppFonts.INTER_Medium,
                                        ),
                                      ),
                                      TextSpan(
                                        text:
                                        _controller
                                            .userController
                                            .user
                                            ?.address
                                            ?.first
                                            .streetName ??
                                            "No Phone Number",
                                        style: TextStyle(
                                          color: AppColors.NEWOFF,
                                          fontSize: 14,
                                          fontFamily: AppFonts.INTER_Medium,
                                        ),
                                      ),
                                      TextSpan(
                                        text:
                                        _controller
                                            .userController
                                            .user
                                            ?.address
                                            ?.first
                                            .houseBuilding ??
                                            "No Phone Number",
                                        style: TextStyle(
                                          color: AppColors.NEWOFF,
                                          fontSize: 14,
                                          fontFamily: AppFonts.INTER_Medium,
                                        ),
                                      ),
                                      TextSpan(
                                        text:
                                        _controller
                                            .userController
                                            .user
                                            ?.address
                                            ?.first
                                            .floor ??
                                            "No Phone Number",
                                        style: TextStyle(
                                          color: AppColors.NEWOFF,
                                          fontSize: 14,
                                          fontFamily: AppFonts.INTER_Medium,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                            : GestureDetector(
                          onTap: () async{
                            final result = await Get.to(
                                  () => AddAddressScreen(),
                            );

                            if (result == true) {

                              _controller.fetchAddresses();

                            }
                          },
                              child: Container(
                                                        padding: EdgeInsets.all(10),

                                                        width: double.infinity,
                                                        decoration: BoxDecoration(
                              color: AppColors.DEEP_BLUE,
                              borderRadius: BorderRadius.circular(6),
                                                        ),

                                                        child: Center(
                              child: Text(
                                'Please Add Address',
                                style: TextStyle(
                                  color: AppColors.NEWOFF,
                                  fontSize: 18,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                                                        ),
                                                      ),
                            ),
                        const SizedBox(height: 10),
                        const Text(
                          'Shipping',
                          style: TextStyle(
                            color: AppColors.CREAM,
                            fontSize: 16,
                            fontFamily: AppFonts.INTER_Medium,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          //height: 112,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(6),
                            color: AppColors.DEEP_BLUE,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.only(
                              left: 20,
                              right: 20,
                              bottom: 29,
                              top: 10,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Subtotal',
                                      style: TextStyle(
                                        color: AppColors.CREAM,
                                        fontSize: 16,
                                      ),
                                    ),

                                    Text(
                                      '\$${_controller.total.toString()}',
                                      style: TextStyle(
                                        color: AppColors.NEWOFF,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                const Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Shipping Fee',
                                      style: TextStyle(
                                        color: AppColors.CREAM,
                                        fontSize: 16,
                                      ),
                                    ),

                                    Text(
                                      '\$0.00',
                                      style: TextStyle(
                                        color: AppColors.NEWOFF,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 15),
                                Container(
                                  width: double.infinity,
                                  // height: 50,
                                  decoration: BoxDecoration(
                                    color: AppColors.BACKGROUNDCOLOR,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      left: 13,
                                      right: 14,
                                      top: 14,
                                      bottom: 12,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          'Total',
                                          style: TextStyle(
                                            color: AppColors.CREAM,
                                            fontFamily: AppFonts.INTER_REGULAR,
                                            fontSize: 16,
                                          ),
                                        ),

                                        Text(
                                          '\$${_controller.total.toString()}',
                                          style: TextStyle(
                                            color: AppColors.NEWOFF,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () async {

                    _controller.showLoader();
                    if ((_controller.userController.user?.address?.isNotEmpty ??
                        false)) {
                      String? paymentId = await StripeService.chargeAmount(
                        _controller.total, // _controller.total,
                      );

                      if (paymentId != null) {
                        // ✅ Payment successful
                        print("Payment ID: $paymentId");

                        _controller.orderPlace();
                        _controller.hideLoader();
                        Get.to(() => const OrderPlaceScreen());
                      } else {
                        _controller.hideLoader();
                        // ❌ Payment failed or cancelled
                        Get.snackbar(
                          "Payment Failed",
                          "Transaction was not completed",
                        );
                      }
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      color:
                      (_controller.userController.user?.address?.isNotEmpty ??
                          false)
                          ? AppColors.NEWOFF
                          : AppColors.LIGHT_GREY_N.withOpacity(.40),

                      borderRadius: BorderRadius.circular(4),
                    ),

                    child: Center(
                      child: Text(
                        'Pay',
                        style: TextStyle(
                          color: AppColors.BUTTON_TEXT,
                          fontFamily: AppFonts.INTER_REGULAR,
                          fontSize: 17,
                        ),
                      ),
                    ),
                  ),
                ),

                // CustomBigButton(text: 'Pay', onTap: () async {
                //     String? paymentId = await StripeService.chargeAmount(_controller.total);
                //
                //     if (paymentId != null) {
                //       // ✅ Payment successful
                //       print("Payment ID: $paymentId");
                //
                //       Get.to(() => const OrderPlaceScreen());
                //     } else {
                //       // ❌ Payment failed or cancelled
                //       Get.snackbar(
                //         "Payment Failed",
                //         "Transaction was not completed",
                //       );
                //     }
                //   }, ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
