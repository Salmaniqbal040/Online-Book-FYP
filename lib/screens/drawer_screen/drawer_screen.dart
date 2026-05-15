import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/about_us_screen/about_us_screen.dart';
import 'package:online_book_shop_fyp/screens/check_out_screens/address_screen/address_screen.dart';
import 'package:online_book_shop_fyp/screens/home_screen/home_screen.dart';
import 'package:online_book_shop_fyp/screens/navigation_screen/navigation_screen.dart';
import 'package:online_book_shop_fyp/screens/term_use_screen/term_use_screen.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';

import '../privacy_policy_screen/privacy_policy_screen.dart';
import 'drawer_screen_controller.dart';

class DrawerScreen extends StatelessWidget {
  DrawerScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                children: [
                  Container(
                    color: AppColors.BROWN,
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                              left: 20, right: 20, top: 20, bottom: 20),
                          child: Row(
                            children: [
                              InkWell(
                                  onTap: () {
                                    Get.back();
                                  },
                                  child:
                                      SvgPicture.asset(AppAssets.CROSS_ICON)),
                              const Spacer(),
                              Container(
                                  height: 22,
                                  width: 22,
                                  child: Image.asset(
                                    AppAssets.BACK_ICON,
                                    fit: BoxFit.scaleDown,
                                  ))
                            ],
                          ),
                        ),
                        Image.asset(
                          AppAssets.NOTAT_RED_LOGO,
                          color: AppColors.BROWN.withRed(150),
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 150),
                    child: Container(
                      //height: 100,
                      width: double.infinity,
                      decoration: const BoxDecoration(
                          color: AppColors.WHITE,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20))),
                      child: Padding(
                        padding: const EdgeInsets.only(top: 47),
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                  // decoration: const BoxDecoration(
                                  //     border: Border(
                                  //         left: BorderSide(
                                  //             color:
                                  //                  AppColors.BROWN,
                                  //
                                  //             width: 5))),
                                  child:  Padding(
                                    padding: const EdgeInsets.only(left: 23),
                                    child: GestureDetector(
                                      onTap: (){
                                        Get.offAll(()=> NavigationScreen());
                                      },
                                      child: const Text(
                                        'Home',
                                        style: TextStyle(
                                            color: AppColors.BLACK,
                                            fontSize: 30,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  )),
                              const SizedBox(height: 47),
                              Container(
                                  // decoration: const BoxDecoration(
                                  //     border: Border(
                                  //         left: BorderSide(
                                  //             color: AppColors.BROWN,
                                  //             width: 5))),
                                  child: const Padding(
                                padding: EdgeInsets.only(left: 23),
                                child: Text(
                                  'Payment',
                                  style: TextStyle(
                                      color: AppColors.BLACK,
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold),
                                ),
                              )),
                              const SizedBox(height: 47),
                              Container(
                                  // decoration: const BoxDecoration(
                                  //     border: Border(
                                  //         left: BorderSide(
                                  //             color: AppColors.BROWN,
                                  //             width: 5))),
                                  child:  Padding(
                                padding: const EdgeInsets.only(left: 23),
                                child: GestureDetector(
                                  onTap: (){
                                    Get.to(()=>const AddressScreen());
                                  },
                                  child: const Text(
                                    'Address',
                                    style: TextStyle(
                                        color: AppColors.BLACK,
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              )),
                              const SizedBox(height: 47),
                              Container(
                                  // decoration: const BoxDecoration(
                                  //     border: Border(
                                  //         left: BorderSide(
                                  //             color: AppColors.BROWN,
                                  //             width: 5))),
                                  child:  Padding(
                                padding: const EdgeInsets.only(left: 23),
                                child: GestureDetector(
                                  onTap: (){
                                    Get.to(()=>const PrivacyPolicyScreen());
                                  },
                                  child: const Text(
                                    'Privacy Policy',
                                    style: TextStyle(
                                        color: AppColors.BLACK,
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              )),
                              const SizedBox(height: 47),
                              Container(
                                  // decoration: const BoxDecoration(
                                  //     border: Border(
                                  //         left: BorderSide(
                                  //             color: AppColors.BROWN,
                                  //             width: 5))),
                                  child:  Padding(
                                padding: const EdgeInsets.only(left: 23),
                                child: GestureDetector(
                                  onTap: (){
                                    Get.to(()=>const TermUseScreen());
                                  },
                                  child: const Text(
                                    'Terms and Use',
                                    style: TextStyle(
                                        color: AppColors.BLACK,
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              )),
                              const SizedBox(height: 47),
                              Container(
                                  // decoration: const BoxDecoration(
                                  //     border: Border(
                                  //         left: BorderSide(
                                  //             color: AppColors.BROWN,
                                  //             width: 5))),
                                  child:  Padding(
                                padding: const EdgeInsets.only(left: 23),
                                child: GestureDetector(
                                  onTap: (){
                                    Get.to(()=>const AboutUsScreen());
                                  },
                                  child: const Text(
                                    'About Us',
                                    style: TextStyle(
                                        color: AppColors.BLACK,
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              )),
                              const SizedBox(height: 47),
                              Container(
                                  // decoration: const BoxDecoration(
                                  //     border: Border(
                                  //         left: BorderSide(
                                  //             color: AppColors.BROWN,
                                  //             width: 5))),
                                  child: const Padding(
                                padding: EdgeInsets.only(left: 23),
                                child: Text(
                                  'Contact Us',
                                  style: TextStyle(
                                      color: AppColors.BLACK,
                                      fontSize: 30,
                                      fontWeight: FontWeight.bold),
                                ),
                              ))
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
