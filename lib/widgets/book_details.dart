import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';

import '../screens/book_detail_screen/book_detail_screen.dart';

class BookDetails extends StatelessWidget {
  const BookDetails({
    super.key,
    this.imageUrl,
    this.name,
    this.price,
    this.author, this.id,

  });

  final String? imageUrl;
  final String? name;
  final String? price;
  final String? author;
  final String? id;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Get.to(() => BookDetailScreen(bookId: id!,));
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 20),
        child: Material(
          elevation: 3,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.all(12),
            width: double.infinity,
            decoration: BoxDecoration(

              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// Book Image
                imageUrl != null && imageUrl!.isNotEmpty
                    ? Image.network(
                  imageUrl!,
                  fit: BoxFit.scaleDown,
                  height: 100,
                  width: 60,
                )
                    : Image.asset(
                  AppAssets.BOOK_IMAGE,
                  fit: BoxFit.scaleDown,
                  height: 100,
                  width: 60,
                ),

                const SizedBox(width: 20),

                /// Book Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name ?? 'Unknown Book',
                        style: const TextStyle(
                          color: Color(0xff333333),
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        author ?? 'Unknown Author',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xff666666),
                          fontSize: 13,
                          fontFamily: AppFonts.INTER_REGULAR,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          price != null ? '\$$price' : '\$0.00',
                          style: const TextStyle(
                            color: Color(0xff333333),
                            fontSize: 12,
                            fontFamily: AppFonts.INTER_REGULAR,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
