import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';

import '../add_address_screen/add_address_screen.dart';

class AddressScreen extends StatelessWidget {
  const AddressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      backgroundColor: AppColors.WHITE,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 23, right: 23),
          child: Column(children: [
             const SizedBox(
              height: 28,
            ),
            Row(
              children: [
                InkWell( onTap: (){
                  Get.back();
                },
                    child: const Icon(Icons.arrow_back_ios)),
                const SizedBox(
                  width: 12,
                ),
                const Text(
                  'Address',
                  style: TextStyle(
                      color: AppColors.BROWN,
                      fontSize: 24,
                      fontFamily: AppFonts.INTER_Medium),
                )
              ],
            ),
            SizedBox(height: 21),
            Container(
              width: double.infinity,
              //height: 112,
              decoration: BoxDecoration(
                color: Color(0xffFFEAEB),
                  borderRadius: BorderRadius.circular(6),
                  ),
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
            const SizedBox(
              height: 21
            ),
            Container(
              width: double.infinity,
              //height: 112,
              decoration: BoxDecoration(
                  color: AppColors.WHITE,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                      color: const Color(0xff263238).withOpacity(.12))),
              child: const Padding(
                padding: EdgeInsets.only(top: 19, left: 20, bottom: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Office',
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
            SizedBox(height: 21),
            Row(
              children: [
                const Spacer(),
                InkWell( onTap: (){
                  Get.to(()=> AddAddressScreen() );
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
          ],),
        ),
      ),
    );
  }
}
