import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';

class SelectAreaScreen extends StatelessWidget {
  const SelectAreaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: Padding(
        padding: const EdgeInsets.only(left: 23, right: 23),
        child: SingleChildScrollView(
          child: SafeArea(
            child: Column(children: [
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
                    'Select Area',
                    style: TextStyle(
                        color: AppColors.BROWN,
                        fontSize: 24,
                        fontFamily: AppFonts.INTER_Medium),
                  )
                ],
              ),
              SizedBox(height: 29),
              Row(

                children: [
                  Expanded(
                    child: Container(
                      height: 36,
                      child: TextField(

                        controller: TextEditingController(),
                        decoration: InputDecoration(
                            contentPadding: const EdgeInsets.only(top: 5),
                            enabledBorder: OutlineInputBorder(
                                borderSide:
                                const BorderSide(color: Colors.transparent),
                                borderRadius: BorderRadius.circular(
                                  10,
                                )),
                            focusedBorder: OutlineInputBorder(
                                borderSide:
                                const BorderSide(color: Colors.transparent),
                                borderRadius: BorderRadius.circular(
                                  10,
                                )),
                            filled: true,
                            fillColor:const Color(0xff767680).withOpacity(.12),
                            hintText: 'Search',
                            hintStyle:  TextStyle(
                                fontSize: 17, color: const Color(0xff3C3C43).withOpacity(.60)),
                            prefixIcon: IconButton(
                              icon:  Icon(Icons.search,
                                  color:  const Color(0xff3C3C43).withOpacity(.60)),
                              onPressed: () {},
                            ),
                            border: InputBorder.none,
                            suffixIcon: IconButton(icon: const Icon(Icons.mic,color: Color(0xff8E8E93),), onPressed: () {  },)
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],),
          ),
        ),
      ),
    );
  }
}
