import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/book_detail_screen/book_detail_screen_controller.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

import '../../auth_controller.dart';

class BookDetailScreen extends StatelessWidget {
  BookDetailScreen({super.key, required this.bookId});

  final String bookId;

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final _controller = Get.put(BookDetailScreenController(bookId: bookId));
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Column(
                children: [
                  GetBuilder<BookDetailScreenController>(
                    builder: (controller) {
                      if (_controller.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      if (_controller.book == null) {
                        return const Center(child: Text('Book not found'));
                      }

                      return Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.only(
                              left: 20,
                              right: 20,
                              top: 26,
                              bottom: 20,
                            ),
                            color: AppColors.BROWN,
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        Get.back();
                                      },
                                      child: const Icon(Icons.arrow_back_ios),
                                    ),
                                    auth.isAdmin
                                        ? const SizedBox.shrink()
                                        : Obx(
                                            () => InkWell(
                                              onTap: () async {
                                                await _controller.toggleLike();
                                              },
                                              child: _controller.isTapped.value
                                                  ? SvgPicture.asset(
                                                      AppAssets.HEART_ICON,
                                                      color: const Color(
                                                        0xffF2C94C,
                                                      ),
                                                    )
                                                  : SvgPicture.asset(
                                                      AppAssets.HEART_ICON,
                                                    ),
                                            ),
                                          ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                _controller.book!.image != null &&
                                        _controller.book!.image!.isNotEmpty
                                    ? Image.network(
                                        _controller.book!.image!,
                                        fit: BoxFit.scaleDown,
                                        height: 300,
                                        width: 260,
                                      )
                                    : Image.asset(
                                        AppAssets.BOOK_IMAGE,
                                        fit: BoxFit.scaleDown,
                                        height: 300,
                                        width: 260,
                                      ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 35),

                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: Alignment.center,
                                  child: Text(
                                    _controller.book!.name ?? 'No Title',
                                    style: const TextStyle(
                                      color: AppColors.BLACK,
                                      fontSize: 17,
                                      fontFamily: AppFonts.INTER_Medium,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Author',
                                      style: TextStyle(
                                        color: AppColors.BLACK,
                                        fontSize: 18,
                                        fontFamily: AppFonts.INTER_SEMIBOLD,
                                      ),
                                    ),
                                    auth.isAdmin
                                        ? const SizedBox.shrink()
                                        : Container(
                                            padding: EdgeInsets.all(4),
                                            // height: 25,
                                            width: 97,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                width: 1,
                                                color: const Color(0xffDADADA),
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    _controller.decrement();
                                                  },

                                                  child: Icon(
                                                    Icons.remove,
                                                    color: AppColors.BLACK,
                                                    size: 18,
                                                  ),
                                                  // Text(
                                                  //
                                                  //   '-',
                                                  //   style: TextStyle(
                                                  //     color: AppColors.BLACK,
                                                  //     fontSize: 20,
                                                  //     fontFamily:
                                                  //         AppFonts.INTER_BOLD,
                                                  //   ),
                                                  // ),
                                                ),

                                                Text(
                                                  '${_controller.count}',
                                                  style: TextStyle(
                                                    color: AppColors.BROWN,
                                                    fontSize: 14,
                                                    fontFamily: AppFonts
                                                        .INTER_SEMIBOLD,
                                                  ),
                                                ),

                                                GestureDetector(
                                                  onTap: () {
                                                    _controller.increment();
                                                  },
                                                  child: Icon(
                                                    Icons.add_rounded,
                                                    color: AppColors.BLACK,
                                                    size: 18,
                                                  ),

                                                  // Text(
                                                  //   '+',
                                                  //   style: TextStyle(
                                                  //     color: AppColors.BLACK,
                                                  //     fontSize: 20,
                                                  //     fontFamily:
                                                  //         AppFonts.INTER_BOLD,
                                                  //   ),
                                                  // ),
                                                ),
                                              ],
                                            ),
                                          ),
                                  ],
                                ),
                                const SizedBox(height: 10),

                                Text(
                                  _controller.book!.author ?? 'No Auth',
                                  style: TextStyle(
                                    color: Color(0xff666666),
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                const Text(
                                  'Overview of the Book',
                                  style: TextStyle(
                                    color: AppColors.BLACK,
                                    fontSize: 18,
                                    fontFamily: AppFonts.INTER_SEMIBOLD,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  _controller.book!.description ?? 'No Auth',
                                  style: TextStyle(
                                    color: Color(0xff666666),
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  '\$${_controller.book!.price}',
                                  style: TextStyle(
                                    color: AppColors.BROWN,
                                    fontSize: 24,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: auth.isAdmin
          ? const SizedBox.shrink()
          : Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                bottom: 40,
                top: 10,
              ),
              child: CustomBigButton(
                text: '+ Add to Cart',
                onTap: () => _controller.addToCart(),
              ),
            ),
    );
  }
}
