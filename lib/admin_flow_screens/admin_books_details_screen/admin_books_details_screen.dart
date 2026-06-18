import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/book_details.dart';

import 'admin_books_details_controller.dart';

class AdminBooksDetailsScreen extends StatelessWidget {
  AdminBooksDetailsScreen({
    super.key,
    required this.catId,
    required this.catName,
  });

  final String catId;
  final String catName;

  @override
  Widget build(BuildContext context) {
    final _controller = Get.put(AdminBooksDetailsController(categoryId: catId));
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 23, right: 23, top: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: const Icon(Icons.arrow_back_ios,color: AppColors.DEEP_BLUE,),
                  ),
                  const SizedBox(width: 8),

                  Text(
                    catName,
                    style: TextStyle(
                      color: AppColors.NEWOFF,
                      fontSize: 24,
                      fontFamily: AppFonts.INTER_Medium,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              GetBuilder<AdminBooksDetailsController>(
                // init: AdminBooksDetailsController(),
                builder: (context) {
                  if (_controller.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: _controller.books.length,
                      itemBuilder: (context, index) {
                        final book = _controller.books[index];
                        return BookDetails(
                          author: book.author,
                          imageUrl: book.image,
                          name: book.name,
                          price: book.price.toString(),
                          id: book.id,
                        );
                      },
                    ),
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
