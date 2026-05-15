import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

import '../../../utils/constants.dart';

class NewCardScreen extends StatelessWidget {
  const NewCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(left: 23, right: 23),
            child: Column(children: [
              const SizedBox(
                height: 28,
              ),
              Row(
                children: [
                  InkWell(onTap: (){
                    Get.back();
                  },child: const Icon(Icons.arrow_back_ios)),
                  const SizedBox(
                    width: 12,
                  ),
                  const Text(
                    'Add New Card',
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
                        hintText: 'Card on Name',
                        hintStyle: TextStyle(fontSize: 17,
                            color: const Color(0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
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
                        hintText: 'Card number',
                        hintStyle: TextStyle(fontSize: 17,
                            color: const Color(0xff000000).withOpacity(.50))
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Row(children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xffDDDDDD))),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                      child: TextFormField(
                        cursorColor: AppColors.BLACK,
                        decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Ex.Date  mm/yy',
                            hintStyle: TextStyle(fontSize: 17,
                                color: const Color(0xff000000).withOpacity(.50))
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 18),
                Container(
                  width: 117,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: const Color(0xffDDDDDD))),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 21, top: 4, bottom: 0),
                    child: TextFormField(
                      cursorColor: AppColors.BLACK,
                      decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: 'CVC',
                          hintStyle: TextStyle(fontSize: 17,
                              color: const Color(0xff000000).withOpacity(.50))
                      ),
                    ),
                  ),
                ),
              ],),
              SizedBox(height: 20),
              CustomBigButton(text: 'Save'),
            ],),
          ),
        ),
      ),
    );
  }
}
