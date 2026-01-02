import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/subcategory_books_screen/subcategory_books_screen.dart';

import '../utils/constants.dart';

class BooksNames extends StatelessWidget {
   BooksNames({super.key, required this.text});


  final String text;
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      InkWell( onTap: (){
       // Get.to(()=>SubCategoryBooksScreen());
      },
        child: Row(
          children: [
             Text(text,style: TextStyle(color: AppColors.BLACK,fontFamily: AppFonts.INTER_REGULAR,fontSize: 13),),
            const Spacer(),
            SvgPicture.asset(AppAssets.MORE_ARROW),
          ],
        ),
      ),
      SizedBox(height:8),
      Container(
        height: 1,
        color: Color(0xffDDDDDD),
      ),
      SizedBox(height: 5,),
    ],);
  }
}
