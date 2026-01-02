import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../utils/constants.dart';

class AdminOrderHistory extends StatelessWidget {
  const AdminOrderHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: Column(
          children: [
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
              //  const Icon(Icons.arrow_back_ios),

                Text(
                  'Order History',
                  style: TextStyle(
                    color: AppColors.BROWN,
                    fontSize: 24,
                    fontFamily: AppFonts.INTER_Medium,
                  ),
                ),
              //  Opacity(opacity: 0, child: Icon(Icons.arrow_back_ios)),
              ],
            ),
            SizedBox(height: 20),
            SizedBox(
              // height: 100,
              width: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      AppAssets.BOOK_IMAGE,
                      fit: BoxFit.scaleDown,
                      height: 100,
                      width: 100,
                    ),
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
                            'Mount Sinai Expert Guides: Obstetrics And Gynecology, 1st Edition',
                          ),
                          const SizedBox(height: 6),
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
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                              Text(
                                ' \$2.99',
                                style: TextStyle(
                                  color: AppColors.BLACK,
                                  fontSize: 12,
                                  fontFamily: AppFonts.INTER_REGULAR,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Text(
                                DateFormat(
                                  'dd /MM /yyyy',
                                ).format(DateTime.now()),
                              ),
                              const Spacer(),
                              InkWell(
                                child: Container(
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        width: 1,
                                        color: AppColors.BROWN,
                                      ),
                                    ),
                                  ),
                                  child: const Text(
                                    'Cancel  Order',
                                    style: TextStyle(
                                      color: AppColors.BROWN,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
