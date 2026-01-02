import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/check_out_screens/select_area_screen/select_area_screen.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

import '../../../utils/constants.dart';

class AddAddressScreen extends StatelessWidget {
  const AddAddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.WHITE,
      body: Padding(
        padding: const EdgeInsets.only(left: 23, right: 23),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
              const SizedBox(
              height: 28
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
                  'Add Address',
                  style: TextStyle(
                      color: AppColors.BROWN,
                      fontSize: 24,
                      fontFamily: AppFonts.INTER_Medium),
                )
              ],
            ),
            const SizedBox(height: 28),
            Container(
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: const Color(0xffDDDDDD))),
              child: Padding(
                padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                child: TextFormField(
                  cursorColor: AppColors.BLACK,
                  decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Title (Home,Office..)',
                      hintStyle: TextStyle(fontSize: 17,
                          color: const Color(0xff000000).withOpacity(.50))
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: const Color(0xffDDDDDD))),
              child: Padding(
                padding:  const EdgeInsets.only(left: 21, top: 14, bottom: 15,right: 10),
                child: Row(
                  children: [
                    InkWell( onTap: (){
                      Get.to(()=>SelectAreaScreen());
                    },
                      child: Text('Select Area', style: TextStyle(
                        fontSize: 17, color: const Color(0xff000000).withOpacity(.50),)
                      ),
                    ),
                    const Spacer(),
                    SvgPicture.asset(AppAssets.ARROW_DOWN_ICON),
                  ],
                ),
              ),),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xffDDDDDD))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                  child: TextFormField(
                    cursorColor: AppColors.BLACK,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Block',
                        hintStyle: TextStyle(fontSize: 17, color: const Color(
                            0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xffDDDDDD))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                  child: TextFormField(
                    cursorColor: AppColors.BLACK,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Street Name',
                        hintStyle: TextStyle(fontSize: 17, color: const Color(
                            0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xffDDDDDD))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                  child: TextFormField(
                    cursorColor: AppColors.BLACK,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Avenue',
                        hintStyle: TextStyle(fontSize: 17, color: const Color(
                            0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xffDDDDDD))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                  child: TextFormField(
                    cursorColor: AppColors.BLACK,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'House/Building',
                        hintStyle: TextStyle(fontSize: 17, color: const Color(
                            0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xffDDDDDD))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                  child: TextFormField(
                    cursorColor: AppColors.BLACK,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Floor',
                        hintStyle: TextStyle(fontSize: 17, color: const Color(
                            0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xffDDDDDD))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                  child: TextFormField(
                    cursorColor: AppColors.BLACK,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Apartment/Flat',
                        hintStyle: TextStyle(fontSize: 17, color: const Color(
                            0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xffDDDDDD))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                  child: TextFormField(
                    cursorColor: AppColors.BLACK,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Extra Description',
                        hintStyle: TextStyle(fontSize: 17, color: const Color(
                            0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: const Color(0xffDDDDDD))),
                child: Padding(
                  padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                  child: TextFormField(
                    cursorColor: AppColors.BLACK,
                    decoration: InputDecoration(
                        border: InputBorder.none,
                        hintText: 'Phone Number',
                        hintStyle: TextStyle(fontSize: 17, color: const Color(
                            0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: (){
                  Get.back();
                },
                  child: CustomBigButton(text: 'Save')),
              const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
