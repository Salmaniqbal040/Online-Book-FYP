import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/models/book_model.dart';

import '../../utils/constants.dart';
import '../../widgets/book_details.dart';

class AiSuggestionBooks extends StatelessWidget {
  const AiSuggestionBooks({super.key, required this.books});

  final List<BookModel> books;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 23, right: 23, top: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: const Icon(Icons.arrow_back_ios),
                    ),

                    Text(
                      'Recommended Books',
                      style: TextStyle(
                        color: AppColors.BROWN,
                        fontSize: 24,
                        fontFamily: AppFonts.INTER_Medium,
                      ),
                    ),
                    Opacity(
                      opacity: 0.0,
                      child: InkWell(
                        onTap: () {
                          Get.back();
                        },
                        child: const Icon(Icons.arrow_back_ios),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),
                books.isEmpty
                    ? Center(
                        child: Material(
                          elevation: 3,
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            margin: EdgeInsets.only(top: 20),
                            width: double.infinity,
                            height: 100,

                            child: Center(
                              child: Text(
                                'No Books Suggestions Found',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: AppFonts.INTER_BOLD,
                                  color: AppColors.BLACK
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: books.length,
                        itemBuilder: (BuildContext context, int index) {
                          final book = books[index];

                          return BookDetails(
                            author: book.author,
                            imageUrl: book.image,
                            id: book.id,
                            name: book.name,
                            price: book.price.toString(),
                          );
                        },
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
