import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/home_screen/home_screen.dart';
import 'package:online_book_shop_fyp/screens/navigation_screen/navigation_screen.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

class OrderPlaceScreen extends StatelessWidget {
  const OrderPlaceScreen({super.key});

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
                    child: const Icon(Icons.arrow_back_ios)),
              ),
              const SizedBox(height: 80),
              Align(
                  alignment: Alignment.center,
                  child: SvgPicture.asset(
                    AppAssets.PLACE_ORDER,
                    fit: BoxFit.scaleDown,
                  )),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.only(left: 60),
                child: Text(
                  'Thank you, your order has been placed',
                  style: TextStyle(
                      color: AppColors.BROWN,
                      fontSize: 22,
                      fontFamily: AppFonts.INTER_Medium),
                ),
              ),
              const SizedBox(height: 12),
              RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: 'Your reference number is',
                      style: TextStyle(
                          color: const Color(0xff263238).withOpacity(.80),
                          fontSize: 16)),
                  TextSpan(
                      text: ' #1234abc.',
                      style: TextStyle(
                          color: const Color(0xff263238).withOpacity(.80),
                          fontSize: 16,
                          fontWeight: FontWeight.bold))
                ]),
              ),
              Text('An order confirmation email has been sent to ',
                  style: TextStyle(
                    color: const Color(0xff263238).withOpacity(.80),
                    fontSize: 16,
                  )),
              Spacer(),
              InkWell(
                  onTap: () {
                    Get.offAll(() => NavigationScreen());
                  },
                  child: CustomBigButton(text: 'Shop More')),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
