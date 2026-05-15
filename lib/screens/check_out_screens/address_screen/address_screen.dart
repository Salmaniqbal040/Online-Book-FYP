import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/utils/user_controller.dart';

import '../add_address_screen/add_address_screen.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userController = Get.find<UserController>();
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 23, right: 23),
          child: Column(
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
                    'Address',
                    style: TextStyle(
                      color: AppColors.NEWOFF,
                      fontSize: 24,
                      fontFamily: AppFonts.INTER_Medium,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 25),
              Expanded(
                child: ListView.builder(
                  itemCount: userController.user?.address?.length,
                  itemBuilder: (context, index) {
                    final item = userController.user!.address![index];

                    return Container(
                      width: double.infinity,
                      //height: 112,
                      decoration: BoxDecoration(
                        color: AppColors.DEEP_BLUE,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(top: 19, left: 20, bottom: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title ?? '',
                              style: TextStyle(
                                color: AppColors.CREAM,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(height: 6),
                            Text(
                              '+965 784 4874 4545',
                              style: TextStyle(color: AppColors.NEWOFF),
                            ),
                            SizedBox(height: 6),
                            Text(
                              'P.O.Box : 964 - Safat, Shuwaikh,Kuwait City',
                              style: TextStyle(color: AppColors.NEWOFF),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 21),

              SizedBox(height: 21),
              Row(
                children: [
                  const Spacer(),
                  InkWell(
                    onTap: () {
                      Get.to(() => AddAddressScreen());
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(width: 1, color: AppColors.NEWOFF),
                        ),
                      ),
                      child: const Text(
                        '+ New Address',
                        style: TextStyle(color: AppColors.NEWOFF, fontSize: 16),
                      ),
                    ),
                  ),
                  SizedBox(height: 21),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
