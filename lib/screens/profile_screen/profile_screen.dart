import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:online_book_shop_fyp/screens/profile_screen/profile_screen_controller.dart';

import '../../utils/constants.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final _controller = Get.put(ProfileScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      key: _controller.scaffoldkey,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 144,
              decoration: const BoxDecoration(
                  color: AppColors.DEEP_BLUE,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(15),
                    bottomRight: Radius.circular(15),
                  )),
              child: Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  children: [
                    DottedBorder(
                      // borderType: BorderType.RRect,
                      // dashPattern: const [8, 4],
                      // radius: const Radius.circular(25),
                      // color: AppColors.WHITE,
                      // strokeWidth: 1,
                      // padding: const EdgeInsets.all(8.5),
                      child: ClipRRect(
                        borderRadius: const BorderRadius.all(Radius.circular(12)),
                        child: Container(
                          height: 85,
                          width: 85,
                          decoration: BoxDecoration(
                              color: const Color(0xffEDF1FA),
                              borderRadius: BorderRadius.circular(25)),
                          child: Image.asset(AppAssets.EMOJI),
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 26,
                    ),
                    const Padding(
                      padding: EdgeInsets.only(top: 30),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alice Smith',
                            style: TextStyle(
                                color: AppColors.WHITE,
                                fontFamily: AppFonts.INTER_Medium,
                                fontSize: 16),
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Text(
                            '+191 345678 ',
                            style: TextStyle(
                                color: AppColors.WHITE,
                                fontFamily: AppFonts.INTER_Medium,
                                fontSize: 16),
                          ),
                          SizedBox(
                            height: 8,
                          ),
                          Text(
                            'AliceSmith@gmail.com',
                            style: TextStyle(
                                color: AppColors.WHITE,
                                fontFamily: AppFonts.INTER_Medium,
                                fontSize: 16),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            const Padding(
              padding: EdgeInsets.only(left: 27),
              child: Text(
                'Order',
                style: TextStyle(
                    color: AppColors.BROWN,
                    fontSize: 24,
                    fontFamily: AppFonts.INTER_Medium),
              ),
            ),
            const SizedBox(
              height: 15,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20, right: 55),
              child:Obx(() =>  Row(
                children: [
                  InkWell(
                      onTap: () => _controller.selectIndex(0),
                      child:Container(
                          height: 50,
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                    width: 4,
                                    color:  _controller.selectedIndex.value == 0
                                        ? AppColors.BROWN
                                        : Colors.transparent,
                                  ))),
                          child: Padding(
                            padding:
                            const EdgeInsets.only(top: 15, bottom: 10),
                            child: Center(
                                child: Text(
                                  'Active',
                                  style: TextStyle(
                                      color: _controller.selectedIndex.value == 0
                                          ? AppColors.BROWN
                                          : AppColors.BLACK,
                                      fontSize: 18,
                                      fontFamily: AppFonts.INTER_REGULAR),
                                )),
                          ))),
                  const Spacer(),
                  InkWell(
                      onTap: () => _controller.selectIndex(1),

                      // onTap: () {
                      // //   // _controller.selectPending();
                      // //   // print('object');
                      // // },
                      child:Container(
                          height: 50,
                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                    width: 4,
                                    color:  _controller.selectedIndex.value ==1
                                        ? AppColors.BROWN
                                        : Colors.transparent,
                                  ))),
                          child: Padding(
                            padding:
                            const EdgeInsets.only(top: 15, bottom: 10),
                            child: Center(
                                child: Text(
                                  'Pending',
                                  style: TextStyle(
                                      color: _controller.selectedIndex.value ==1
                                          ? AppColors.BROWN
                                          : AppColors.BLACK,
                                      fontSize: 18,
                                      fontFamily: AppFonts.INTER_REGULAR),
                                )),
                          ))),
                  const Spacer(),
                  InkWell(
                      onTap: () =>_controller.selectIndex(2),

                      // onTap: () {
                      //   // _controller.selectCancel();
                      //   // print('object');
                      // },
                      child: Container(
                        // height: 50,

                          decoration: BoxDecoration(
                              border: Border(
                                  bottom: BorderSide(
                                    width: 4,
                                    color: _controller.selectedIndex.value == 2
                                        ? AppColors.BROWN
                                        : Colors.transparent,
                                  ))),
                          child: Padding(
                            padding:
                            const EdgeInsets.only(top: 15, bottom: 10),
                            child: Center(
                                child: Text(
                                  'Cancel',
                                  style: TextStyle(
                                      color: _controller.selectedIndex.value == 2
                                          ? AppColors.BROWN
                                          : AppColors.BLACK,
                                      fontSize: 18,
                                      fontFamily: AppFonts.INTER_REGULAR),
                                )),
                          ))),
                ],
              )),
            ),
            const SizedBox(
              height: 25,
            ),
            Container(
              padding: const EdgeInsets.only(left: 20, right: 20),
              // height: 100,
              width: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child:
                        Image.asset(AppAssets.BOOK_IMAGE, fit: BoxFit.scaleDown,height: 100,width: 100,),
                  ),
                  // const SizedBox(
                  //   width: 20,
                  // ),
                  Expanded(
                    child: Padding(
                   padding: const EdgeInsets.only(top: 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                              maxLines: null,
                              'Mount Sinai Expert Guides: Obstetrics And Gynecology, 1st Edition'),
                          const SizedBox(
                            height: 6,
                          ),
                          const Row(
                            children: [
                              Expanded(
                                child: Text(
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  'by Rhoda Sperling (Editor),',
                                  style: TextStyle(
                                      color: Color(0xff666666),
                                      fontFamily: AppFonts.INTER_REGULAR,
                                      fontSize: 13),
                                ),
                              ),
                              Text(
                                ' \$2.99',
                                style: TextStyle(
                                    color: AppColors.BLACK,
                                    fontSize: 12,
                                    fontFamily: AppFonts.INTER_REGULAR),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          Row(
                            children: [
                              Text(
                                DateFormat('dd /MM /yyyy').format(DateTime.now()),
                              ),
                              const Spacer(),
                              InkWell(
                                child: Container(
                                  decoration: const BoxDecoration(
                                      border: Border(
                                          bottom:
                                              BorderSide(width:1,color: AppColors.BROWN))),
                                  child: const Text('Cancel  Order',style: TextStyle(color: AppColors.BROWN,fontSize: 13),),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
