import 'package:fan_carousel_image_slider/fan_carousel_image_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/admin_flow_screens/admin_books_details_screen/admin_books_details_screen.dart';
import 'package:online_book_shop_fyp/screens/ai_search_screen/ai_search_screen.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';

import '../../screens/find_books_screen/find_books_screen.dart';
import 'admin_home_screen_controller.dart';

class AdminHomeScreen extends StatelessWidget {
  AdminHomeScreen({super.key});

  final controller = Get.put(AdminHomeScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 27),

              // ),
              const Text(
                'Admin Home',
                style: TextStyle(
                  fontSize: 24,
                  fontFamily: AppFonts.INTER_Medium,
                  color: AppColors.NEWOFF,
                ),
              ),

              const SizedBox(height: 21),
              GetBuilder<AdminHomeScreenController>(
                init: AdminHomeScreenController(),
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
                          Get.to(() => AdminBooksDetailsScreen(catId: category.id!, catName: category.name!));
                        },
                        child: Material(
                          elevation: 3,
                          borderRadius: BorderRadiusGeometry.circular(14),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: AppColors.DEEP_BLUE,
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
                                      color: AppColors.CREAM,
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


            ],
          ),
        ),
      ),
    );
  }
}
