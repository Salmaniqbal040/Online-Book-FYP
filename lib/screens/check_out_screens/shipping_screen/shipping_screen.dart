import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

import '../add_address_screen/add_address_screen.dart';
import '../address_screen/address_screen.dart';
import '../payment_screen/payment_screen.dart';

class ShippingScreen extends StatelessWidget {
  ShippingScreen({super.key});

  Rx<bool> isTapped = Rx(false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.WHITE,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 23, right: 23),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(
                  height: 28,
                ),
                Row(
                  children: [
                    InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: const Icon(Icons.arrow_back_ios)),
                    const SizedBox(
                      width: 12,
                    ),
                    const Text(
                      'Checkout',
                      style: TextStyle(
                          color: AppColors.BROWN,
                          fontSize: 24,
                          fontFamily: AppFonts.INTER_Medium),
                    )
                  ],
                ),
                const SizedBox(
                  height: 33,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 42, right: 42),
                  child: Row(
                    children: [
                      Container(
                        // height: 24,
                        // width: 24,
                        decoration: const BoxDecoration(
                            color: AppColors.BROWN, shape: BoxShape.circle),
                        child: const Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            '1',
                            style: TextStyle(
                                color: AppColors.WHITE,
                                fontSize: 14,
                                fontFamily: AppFonts.INTER_Medium),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          // width: double.infinity,
                          color: const Color(0xff263238).withOpacity(.16),
                        ),
                      ),
                      Container(
                        // height: 24,
                        // width: 24,
                        decoration: const BoxDecoration(
                            color: Color(0xffDADADA), shape: BoxShape.circle),
                        child: const Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            '2',
                            style: TextStyle(
                                color: AppColors.WHITE,
                                fontSize: 14,
                                fontFamily: AppFonts.INTER_Medium),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 1,
                          // width: double.infinity,
                          color: const Color(0xff263238).withOpacity(.16),
                        ),
                      ),
                      Container(
                        // height: 24,
                        // width: 24,
                        decoration: const BoxDecoration(
                            color: Color(0xffDADADA), shape: BoxShape.circle),
                        child: const Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            '3',
                            style: TextStyle(
                                color: AppColors.WHITE,
                                fontSize: 14,
                                fontFamily: AppFonts.INTER_Medium),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 26, top: 8, right: 30),
                  child: Row(
                    children: [
                      const Text(
                        'Shipping',
                        style: TextStyle(
                            color: AppColors.BROWN,
                            fontSize: 14,
                            fontFamily: AppFonts.INTER_Medium),
                      ),
                      const Spacer(),
                      Text(
                        'Payment',
                        style: TextStyle(
                            color: const Color(0xff000000).withOpacity(.50),
                            fontSize: 14,
                            fontFamily: AppFonts.INTER_Medium),
                      ),
                      const Spacer(),
                      Text(
                        'Review',
                        style: TextStyle(
                            color: const Color(0xff000000).withOpacity(.50),
                            fontSize: 14,
                            fontFamily: AppFonts.INTER_Medium),
                      ),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 15,
                ),
                GestureDetector(
                  onTap: () {
                    isTapped.value = !isTapped.value;
                  },
                  child: Obx(() {
                    final isSelected = isTapped.value;
                    return Container(
                      color: const Color(0xffF7F9F9),
                      child: Padding(
                        padding: const EdgeInsets.only(
                            left: 16, right: 13, top: 13, bottom: 16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Text(
                                  isSelected
                                      ? 'Less cart details'
                                      : 'Show cart details',
                                  style: const TextStyle(
                                      color: AppColors.BROWN, fontSize: 16),
                                ),
                                const Spacer(),
                                const Text(
                                  '\$2.99',
                                  style: TextStyle(color: AppColors.BROWN),
                                ),
                                const SizedBox(
                                  width: 5,
                                ),
                                isSelected
                                    ? SvgPicture.asset(AppAssets.UPPER_ARROW)
                                    : SvgPicture.asset(
                                        AppAssets.ARROW_DOWN_ICON),
                              ],
                            ),
                            isSelected
                                ? Column(
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.only(top: 25),
                                        child: Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            SizedBox(
                                                height: 67,
                                                child: ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8),
                                                    child: Image.asset(
                                                        AppAssets.BOOK_IMAGE,
                                                        fit:
                                                            BoxFit.scaleDown))),
                                            const SizedBox(
                                              width: 20,
                                            ),
                                            const Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                      maxLines: null,
                                                      'Mount Sinai Expert Guides: Obstetrics And Gynecology, 1st Edition'),
                                                  SizedBox(
                                                    height: 10,
                                                  ),
                                                  Text(
                                                    maxLines: 3,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    'by Rhoda Sperling (Editor),',
                                                    style: TextStyle(
                                                        color:
                                                            Color(0xff666666),
                                                        fontFamily: AppFonts
                                                            .INTER_REGULAR,
                                                        fontSize: 13),
                                                  ),
                                                  //Spacer(),
                                                  // SizedBox(height: 10,),
                                                  Row(
                                                    children: [
                                                      Spacer(),
                                                      Text(
                                                        ' \$2.99',
                                                        style: TextStyle(
                                                            color: Color(
                                                                0xff333333),
                                                            fontSize: 12,
                                                            fontFamily: AppFonts
                                                                .INTER_REGULAR),
                                                      ),
                                                    ],
                                                  ),
                                                  SizedBox(
                                                    height: 10,
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(
                  height: 18,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10),
                  child: Row(
                    children: [
                      const Text(
                        'Delivery',
                        style: TextStyle(color: AppColors.BLACK, fontSize: 16),
                      ),
                      const Spacer(),
                      InkWell( onTap: (){
                        Get.to(()=> const AddAddressScreen() );
                      },
                        child: Container(
                            decoration: const BoxDecoration(
                                border: Border(
                                    bottom: BorderSide(
                                        width: 1, color: AppColors.BROWN))),
                            child: const Text(
                              '+ New Address',
                              style:
                                  TextStyle(color: AppColors.BROWN, fontSize: 16),
                            )),
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, right: 10, top: 18),
                  child: Row(
                    children: [
                      Text(
                        'Select Address',
                        style: TextStyle(
                            color: const Color(
                              0xff263238,
                            ).withOpacity(.5),
                            fontSize: 13),
                      ),
                      const Spacer(),
                      InkWell(
                          onTap: () {
                            Get.to(() => const AddressScreen());
                          },
                          child: SvgPicture.asset(AppAssets.ARROW_DOWN_ICON)),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  //height: 112,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                          color: const Color(0xff263238).withOpacity(.12))),
                  child: const Padding(
                    padding: EdgeInsets.only(top: 19, left: 20, bottom: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Home',
                          style:
                              TextStyle(color: AppColors.BROWN, fontSize: 12),
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        Text(
                          '+965 784 4874 4545',
                          style: TextStyle(color: AppColors.BLACK),
                        ),
                        SizedBox(
                          height: 6,
                        ),
                        Text('P.O.Box : 964 - Safat, Shuwaikh,Kuwait City')
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Shipping',
                  style: TextStyle(color: AppColors.BROWN),
                ),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  width: double.infinity,
                  //height: 112,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                          color: const Color(0xff263238).withOpacity(.12))),
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 20, right: 20, bottom: 29, top: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Text(
                              'Subtotal',
                              style: TextStyle(
                                  color: AppColors.BLACK, fontSize: 16),
                            ),
                            Spacer(),
                            Text(
                              '\$2.99',
                              style: TextStyle(
                                  color: AppColors.BROWN, fontSize: 16),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        const Row(
                          children: [
                            Text(
                              'Shipping Fee',
                              style: TextStyle(
                                  color: AppColors.BLACK, fontSize: 16),
                            ),
                            Spacer(),
                            Text(
                              '\$0.00',
                              style: TextStyle(
                                  color: AppColors.BROWN, fontSize: 16),
                            ),
                            SizedBox(
                              height: 20,
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        DottedBorder(
                            // borderType: BorderType.RRect,
                            // radius: const Radius.circular(7),
                            // dashPattern: [7, 4],
                            // color: const Color(0xffD6D3D3),
                            // strokeWidth: 2,
                            child: Padding(
                              padding: const EdgeInsets.only(
                                  left: 10, right: 8, top: 9, bottom: 8),
                              child: Row(
                                children: [
                                  const Text(
                                    'Promocode',
                                    style: TextStyle(
                                        color: AppColors.BLACK, fontSize: 16),
                                  ),
                                  const Spacer(),
                                  Container(
                                    decoration: BoxDecoration(
                                        color: AppColors.BROWN,
                                        borderRadius: BorderRadius.circular(6)),
                                    child: const Padding(
                                      padding: EdgeInsets.only(
                                          left: 14,
                                          right: 13,
                                          top: 6,
                                          bottom: 5),
                                      child: Text(
                                        'Apply',
                                        style: TextStyle(
                                            color: AppColors.WHITE,
                                            fontSize: 14),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            )),
                        const SizedBox(
                          height: 20,
                        ),
                        Container(
                          width: double.infinity,
                          // height: 50,
                          decoration: BoxDecoration(
                              color: const Color(0xffFFEAEB),
                              borderRadius: BorderRadius.circular(4)),
                          child: const Padding(
                            padding: EdgeInsets.only(
                                left: 13, right: 14, top: 14, bottom: 12),
                            child: Row(
                              children: [
                                Text(
                                  'Total',
                                  style: TextStyle(
                                      color: AppColors.BLACK,
                                      fontFamily: AppFonts.INTER_REGULAR,
                                      fontSize: 16),
                                ),
                                Spacer(),
                                Text(
                                  '\$2.99',
                                  style: TextStyle(
                                      color: AppColors.BROWN, fontSize: 16),
                                )
                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                InkWell(
                    onTap: () {
                      Get.to(() => PaymentScreen());
                    },
                    child: CustomBigButton(text: 'Pay'))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
