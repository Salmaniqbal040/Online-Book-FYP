import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/subcategory_books_screen/subcategory_books_screen_controller.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/book_details.dart';

class SubCategoryBooksScreen extends StatelessWidget {
  const SubCategoryBooksScreen({super.key, this.subCategoryId});

  final subCategoryId;

  @override
  Widget build(BuildContext context) {
    final _controller = Get.put(
      SubcategoryBooksScreenController(subCatId: subCategoryId),
    );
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
                  children: [
                    InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: const Icon(Icons.arrow_back_ios),
                    ),
                    const SizedBox(width: 8),
                    const Text('Kuwait University'),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 32),
                  child: Text(
                    'Health Sciences',
                    style: TextStyle(
                      color: AppColors.CREAM,
                      fontSize: 24,
                      fontFamily: AppFonts.INTER_Medium,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 36,
                        child: TextField(
                          controller: TextEditingController(),
                          decoration: InputDecoration(
                            contentPadding: const EdgeInsets.only(top: 5),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.transparent,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Colors.transparent,
                              ),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            filled: true,
                            fillColor: const Color(0xff767680).withOpacity(.12),
                            hintText: 'Search',
                            hintStyle: TextStyle(
                              fontSize: 17,
                              color: const Color(0xff3C3C43).withOpacity(.60),
                            ),
                            prefixIcon: IconButton(
                              icon: const Icon(
                                Icons.search,
                                color: AppColors.BLACK,
                              ),
                              onPressed: () {},
                            ),
                            border: InputBorder.none,
                            suffixIcon: IconButton(
                              icon: const Icon(Icons.mic),
                              onPressed: () {},
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                GetBuilder<SubcategoryBooksScreenController>(
                  builder: (context) {
                    if (_controller.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return ListView.builder(
                      itemCount: _controller.books.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (BuildContext context, int index) {
                        final book = _controller.books[index];

                        return BookDetails(
                          author: book.author,
                          imageUrl: book.image,
                          name: book.name,
                          price: book.price.toString(),
                          id: book.id,
                        );
                      },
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
