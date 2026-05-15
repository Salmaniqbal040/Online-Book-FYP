import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:online_book_shop_fyp/screens/favourite_screen/favourite_screen_controller.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/book_details.dart';
import 'package:get/get.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _controller = Get.put(FavouriteScreenController());
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: GetBuilder<FavouriteScreenController>(
                builder: (controller) {
                  if (controller.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (controller.favouriteBooks!.isEmpty) {
                    return const Center(
                      child: Text(
                        'No Favourite Book',
                        style: TextStyle(
                          color: AppColors.NEWOFF,
                          fontFamily: AppFonts.INTER_BOLD,
                          fontSize: 18,
                        ),
                      ),
                    );
                  }
                  return ListView.builder(
                    itemCount: controller.favouriteBooks!.length,
                    itemBuilder: (context, index) {
                      final book = controller.favouriteBooks![index];

                      return BookDetails(
                        imageUrl: book.image,
                        name: book.name,
                        price: book.price.toString(),
                        isShow: true,
                        toggleLike: () async {
                          await _controller.toggleLike(book.id);
                        },
                        isLiked:
                            book.likedBy?.contains(_controller.uid) ?? false,
                        author: book.author,
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
