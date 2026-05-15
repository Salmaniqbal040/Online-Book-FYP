import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/check_out_screens/add_address_screen/add_address_screen_controller.dart';
import 'package:online_book_shop_fyp/screens/check_out_screens/select_area_screen/select_area_screen.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';
import 'package:online_book_shop_fyp/widgets/customtextfield.dart';

import '../../../utils/constants.dart';

class AddAddressScreen extends StatelessWidget {
  const AddAddressScreen({super.key});



  @override
  Widget build(BuildContext context) {
    final _controller = Get.put(AddAddressScreenController());
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: Padding(
        padding: const EdgeInsets.only(left: 23, right: 23),
        child: SafeArea(
          child: SingleChildScrollView(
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
                      'Add Address',
                      style: TextStyle(
                        color: AppColors.NEWOFF,
                        fontSize: 24,
                        fontFamily: AppFonts.INTER_Medium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                CustomTextField(hintText: 'Title (Home,Office..)',controller: _controller.titleController,),
                const SizedBox(height: 20),
                CustomTextField(hintText: 'Block',controller: _controller.blockController,),
                const SizedBox(height: 20),
                CustomTextField(hintText: 'Street Name',controller: _controller.streetNumberController,),
                const SizedBox(height: 20),
                CustomTextField(hintText: 'Avenue',controller: _controller.avenueController,),
                const SizedBox(height: 20),
                CustomTextField(hintText: 'House/Building',controller: _controller.houseController),
                const SizedBox(height: 20),
                CustomTextField(hintText: 'Floor',controller: _controller.floorController),
                const SizedBox(height: 20),
                CustomTextField(hintText: 'Apartment/Flat',controller: _controller.flatController),
                const SizedBox(height: 20),
                CustomTextField(hintText: 'Phone Number',controller: _controller.phoneNumberController,),

                const SizedBox(height: 20),
                TextFormField(
                  controller:  _controller.descriptionController,
                  maxLines: 4,
                  cursorColor: AppColors.NEWOFF,
                  style: TextStyle(color: AppColors.NEWOFF,fontSize: 16),
                  decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: BorderSide(color: AppColors.NEWOFF, width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(4),
                      borderSide: BorderSide(color: AppColors.NEWOFF, width: 1),
                    ),
                    hintText: 'Extra Description',
                    hintStyle: TextStyle(
                      fontSize: 17,
                      color: AppColors.LIGHT_GREY_N,
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                InkWell(
                  onTap: () {
                    Get.back();
                  },
                  child: CustomBigButton(
                    text: 'Save',
                    onTap: () => _controller.saveAddress(),
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
