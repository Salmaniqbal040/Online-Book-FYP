import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/ai_search_screen/ai_search_screen_controller.dart';
import 'package:online_book_shop_fyp/screens/ai_suggestion_books/ai_suggestion_books.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

class AiSearchScreen extends StatelessWidget {
  const AiSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final _controller = Get.put(AiSearchScreenController());
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          // mainAxisAlignment: MainAxisAlignment.center,
          spacing: 15,
          children: [
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Icon(Icons.arrow_back_ios_new_rounded,color: AppColors.DEEP_BLUE,),
                ),
                Text(
                  textAlign: TextAlign.center,
                  'Find Your Perfect Book',
                  style: TextStyle(
                    color: AppColors.NEWOFF,
                    fontFamily: AppFonts.INTER_SEMIBOLD,

                    fontSize: 24,
                  ),
                ),
                Opacity(
                  opacity: 0,
                  child: Icon(Icons.arrow_back_ios_new_rounded),
                ),
              ],
            ),
            Text(
              textAlign: TextAlign.center,
              'Tell us your requirement and we’ll recommend the best books',
              style: TextStyle(
                color: AppColors.LIGHT_GREY_N,
                fontFamily: AppFonts.INTER_REGULAR,
                fontSize: 16,
              ),
            ),
            TextFormField(
              cursorColor: AppColors.CREAM,
              controller: _controller.searchController,
              maxLines: 10,
              style: TextStyle(color: AppColors.NEWOFF),
              decoration: InputDecoration(
                hintText: 'Your Requirement',
                hintStyle: TextStyle(
                  color: AppColors.LIGHT_GREY_N,
                  fontSize: 14,
                  fontFamily: AppFonts.INTER_REGULAR,
                ),

                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: BorderSide(color: AppColors.GREY, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(4),
                  borderSide: BorderSide(color: AppColors.GREY, width: 1),
                ),
                // suffixIcon: isPassword == true?SvgPicture.asset(
                //   AppAssets.PASSWORD_ICON,
                //   height: 12.42,
                //   width: 19.2,
                //   fit: BoxFit.scaleDown,
                // ):const SizedBox.shrink(),
              ),
            ),
            CustomBigButton(
              text: 'Find Books',
              onTap: () => _controller.getRecommendedBooks(),
            ),
          ],
        ),
      ),
    );
  }
}
