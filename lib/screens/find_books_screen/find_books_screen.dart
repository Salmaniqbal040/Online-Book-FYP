import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/book_detail_screen/book_detail_screen.dart';
import 'package:online_book_shop_fyp/screens/find_books_screen/find_books_screen_controller.dart';
import 'package:online_book_shop_fyp/screens/subcategory_books_screen/subcategory_books_screen.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/books_names.dart';

class FindBooksScreen extends StatelessWidget {
  FindBooksScreen({super.key, required this.catId});

  final String catId;

  @override
  Widget build(BuildContext context) {
    final _controller = Get.put(FindBooksScreenController(categoryId: catId));

    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [


            Padding(
              padding: const EdgeInsets.only(left: 23, right: 16, top: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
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
                      SizedBox(height: 8,),
                      const Text(
                        'Find Books',
                        style: TextStyle(
                          color: AppColors.NEWOFF,
                          fontSize: 24,
                          fontFamily: AppFonts.INTER_Medium,
                        ),
                      ),
                    ],
                  ),

                  GetBuilder<FindBooksScreenController>(
                    builder: (controller) {
                      if (controller.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      return ListView.builder(
                        shrinkWrap: true,
                        itemCount: controller.subcategories.length,
                        itemBuilder: (context, index) {
                          final sub = controller.subcategories[index];
                          return GestureDetector(
                            onTap: () {
                              Get.to(
                                () => SubCategoryBooksScreen(
                                  subCategoryId: sub.id,
                                  catName: sub.name!,
                                ),
                              );
                            },
                            child: Container(
                              height: 50,
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(
                                    width: 1,
                                    color: Color(0xffDDDDDD),
                                  ),
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    sub.name ?? '',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AppColors.NEWOFF,
                                      fontFamily: AppFonts.INTER_REGULAR,
                                    ),
                                  ),

                                  SvgPicture.asset(
                                    AppAssets.MORE_ARROW,
                                    color: AppColors.NEWOFF,
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),

                  // Obx(
                  //   () => ListView.builder(
                  //     //scrollDirection: Axis.vertical,
                  //
                  //     shrinkWrap: true,
                  //     itemCount: _controller.subcategories.length,
                  //     itemBuilder: (context, index) => ListTile(
                  //       dense: true,
                  //       contentPadding: EdgeInsets.zero,
                  //       visualDensity:
                  //           const VisualDensity(horizontal: 0, vertical: -4),
                  //       title:
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
