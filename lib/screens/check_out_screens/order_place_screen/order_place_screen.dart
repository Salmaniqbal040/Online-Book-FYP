import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/home_screen/home_screen.dart';
import 'package:online_book_shop_fyp/screens/navigation_screen/navigation_screen.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

class OrderPlaceScreen extends StatelessWidget {
  const OrderPlaceScreen({super.key, });



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 23, right: 23),
          child: Column(
            //crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 28),
              Align(
                alignment: Alignment.topLeft,
                child: InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: const Icon(Icons.arrow_back_ios,color: AppColors.DEEP_BLUE,)),
              ),
              const SizedBox(height: 80),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Align(
                        alignment: Alignment.center,
                        child: SvgPicture.asset(
                          AppAssets.PLACE_ORDER,
                          fit: BoxFit.scaleDown,
                        )),
                    const SizedBox(height: 20),
                    Text(textAlign:TextAlign.center,
                      'Thank you, your order has been placed',
                      style: TextStyle(
                          color: AppColors.CREAM,
                          fontSize: 22,
                          fontFamily: AppFonts.INTER_Medium),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // RichText(
              //   text: TextSpan(children: [
              //     TextSpan(
              //         text: 'Your reference number is',
              //         style: TextStyle(
              //             color: AppColors.DEEP_BLUE,
              //             fontSize: 16)),
              //     TextSpan(
              //         text: Ref,
              //         style: TextStyle(
              //             color:AppColors.CREAM,
              //             fontSize: 16,
              //             fontWeight: FontWeight.bold))
              //   ]),
              // ),
              // Text('An order confirmation email has been sent to ',
              //     style: TextStyle(
              //       color: AppColors.DEEP_BLUE,
              //       fontSize: 16,
              //     )),
              CustomBigButton(text: 'Shop More',onTap: () {
                Get.offAll(() => NavigationScreen());
              },),

              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
