import 'package:fan_carousel_image_slider/fan_carousel_image_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/ai_search_screen/ai_search_screen.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';

import '../find_books_screen/find_books_screen.dart';
import 'home_screen_controlelr.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final controller = Get.put(HomeScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.WHITE,
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 27),

              // ),
              const Text(
                'Shop By',
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: AppFonts.INTER_Medium,
                  color: Color(0xff333333),
                ),
              ),
              const SizedBox(height: 21),
              GetBuilder<HomeScreenController>(
                init: HomeScreenController(),
                builder: (controller) {
                  if (controller.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    itemCount: controller.categories.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                        ),
                    itemBuilder: (context, index) {
                      final category = controller.categories[index];

                      return GestureDetector(
                        onTap: () {
                          Get.to(() => FindBooksScreen(catId: category.id!,));
                        },
                        child: Material(
                          elevation: 3,
                          borderRadius: BorderRadiusGeometry.circular(14),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: AppColors.WHITE,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [

                                  Material(
                                    elevation: 1,
                                    borderRadius: BorderRadiusGeometry.circular(8),
                                    child: ClipRRect(
                                      borderRadius: BorderRadiusGeometry.circular(
                                        8,
                                      ),
                                      child: Image.network(category.image!,height: 80,),
                                    ),
                                  ),

                                  const SizedBox(height: 8),


                                  Text(
                                    category.name ?? '',
                                    style: const TextStyle(
                                      color: AppColors.BLACK,
                                      fontSize: 14,
                                      fontFamily: AppFonts.INTER_REGULAR,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
              // Row(
              //   children: [
              //
              //
              //     // Expanded(
              //     //   child: GestureDetector(
              //     //     onTap:  ()=> Get.to(()=>FindBooksScreen()),
              //     //     child: Container(
              //     //       decoration: BoxDecoration(
              //     //         borderRadius: BorderRadius.circular(7),
              //     //         color: AppColors.WHITE,
              //     //       ),
              //     //       child: Padding(
              //     //         padding: const EdgeInsets.all(42),
              //     //         child: Column(
              //     //           children: [
              //     //             SvgPicture.asset(AppAssets.UNI_LOGO),
              //     //             const SizedBox(
              //     //               height: 8,
              //     //             ),
              //     //             const Text(
              //     //               'University',
              //     //               style: TextStyle(
              //     //                   color: AppColors.BLACK,
              //     //                   fontSize: 13,
              //     //                   fontFamily: AppFonts.INTER_REGULAR),
              //     //             )
              //     //           ],
              //     //         ),
              //     //       ),
              //     //     ),
              //     //   ),
              //     // ),
              //     const SizedBox(
              //       width: 27,
              //     ),
              //     Expanded(
              //       child: Container(
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(7),
              //           color: AppColors.WHITE,
              //         ),
              //         child: Padding(
              //           padding: const EdgeInsets.all(42),
              //           child: Column(
              //             children: [
              //               SvgPicture.asset(AppAssets.UNI_LOGO),
              //               const SizedBox(
              //                 height: 8,
              //               ),
              //               const Text(
              //                 'School',
              //                 style: TextStyle(
              //                     color: AppColors.BLACK,
              //                     fontSize: 13,
              //                     fontFamily: AppFonts.INTER_REGULAR),
              //               )
              //             ],
              //           ),
              //         ),
              //       ),
              //     ),
              //   ],
              // ),

              // Row(
              //   children: [
              //     Expanded(
              //       child: Container(
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(7),
              //           color: AppColors.WHITE,
              //         ),
              //         child: Padding(
              //           padding: const EdgeInsets.all(42),
              //           child: Column(
              //             children: [
              //               SvgPicture.asset(AppAssets.UNI_LOGO),
              //               const SizedBox(
              //                 height: 8,
              //               ),
              //               const Text(
              //                 'Competitive',
              //                 style: TextStyle(
              //                     color: AppColors.BLACK,
              //                     fontSize: 13,
              //                     fontFamily: AppFonts.INTER_REGULAR),
              //               )
              //             ],
              //           ),
              //         ),
              //       ),
              //     ),
              //     const SizedBox(
              //       width: 27,
              //     ),
              //     Expanded(
              //       child: Container(
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(7),
              //           color: AppColors.WHITE,
              //         ),
              //         child: Padding(
              //           padding: const EdgeInsets.all(42),
              //           child: Column(
              //             children: [
              //               SvgPicture.asset(AppAssets.UNI_LOGO),
              //               const SizedBox(
              //                 height: 8,
              //               ),
              //               const Text(
              //                 'General',
              //                 style: TextStyle(
              //                     color: AppColors.BLACK,
              //                     fontSize: 13,
              //                     fontFamily: AppFonts.INTER_REGULAR),
              //               )
              //             ],
              //           ),
              //         ),
              //       ),
              //     ),
              //   ],
              // ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () => Get.to(AiSearchScreen()),
                    child: Material(
                      elevation: 3,
                      borderRadius: BorderRadiusGeometry.circular(14),
                      child: Container(
                        height: 150,
                        width: 200,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: AppColors.WHITE,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(AppAssets.UNI_LOGO),
                              const SizedBox(height: 8),
                              const Text(
                                textAlign: TextAlign.center,
                                'AI \nRecommendation',

                                style: TextStyle(
                                  color: AppColors.BLACK,
                                  fontSize: 14,
                                  fontFamily: AppFonts.INTER_REGULAR,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
            ],
          ),
        ),
      ),
    );
  }
}
