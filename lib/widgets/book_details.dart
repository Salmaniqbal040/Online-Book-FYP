import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';

import '../screens/book_detail_screen/book_detail_screen.dart';

class BookDetails extends StatelessWidget {
  const BookDetails({
    super.key,
    this.imageUrl,
    this.name,
    this.price,
    this.author, this.id, this.isLiked, this.isShow,  this.toggleLike, this.quantity, this.isquantity = false,

  });

  final String? imageUrl;
  final String? name;
  final String? price;
  final String? quantity;
  final String? author;
  final String? id;
  final bool?  isLiked;
  final bool? isShow;
  final bool? isquantity ;
  final void Function()? toggleLike;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Container(
        padding: const EdgeInsets.all(12),
        width: double.infinity,

        decoration: BoxDecoration(
          //color: AppColors.WHITE,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Book Image
            GestureDetector(
              onTap: (){
                Get.to(() => BookDetailScreen(bookId: id!,));
              },
              child:  imageUrl != null && imageUrl!.isNotEmpty
                  ? SizedBox(
                height: 100,
                    width: 70,
                    child: ClipRRect(
                                    borderRadius: BorderRadius.circular(4),
                      child: Image.network(
                                      imageUrl!,
                                      fit: BoxFit.scaleDown,
                                      height: 100,
                                      width: 60,
                                    ),
                    ),
                  )
                  : Image.asset(
                AppAssets.BOOK_IMAGE,
                fit: BoxFit.scaleDown,
                height: 100,
                width: 60,
              ),
            ),


            const SizedBox(width: 20),

            /// Book Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          name ?? 'Unknown Book',
                          style: const TextStyle(
                            color: AppColors.CREAM,
                            fontSize: 16,
                            fontFamily: AppFonts.INTER_Medium
                          ),
                        ),
                      ),
                      if(isquantity == true)

                      Text(
                        'x$quantity',
                        style: const TextStyle(
                            color: AppColors.NEWOFF,
                            fontSize: 17,
                            fontFamily: AppFonts.INTER_Medium
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        author ?? 'Unknown Author',
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xffB6C2C9),
                          fontSize: 13,
                          fontFamily: AppFonts.INTER_REGULAR,
                        ),
                      ),
                      if(isShow == true)
                      InkWell(
                        onTap: ()   {
                          toggleLike!();
                        },
                        child: isLiked == true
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
                    ],
                  ),

                //  const SizedBox(height: 10),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      price != null ? '\$$price' : '\$0.00',
                      style: const TextStyle(
                        color: AppColors.NEWOFF,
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
    );
  }
}
