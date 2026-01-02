import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.WHITE,
      body: Padding(
        padding: const EdgeInsets.only(left: 20, right: 20, top: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: 120,
              width: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(AppAssets.BOOK_IMAGE, fit: BoxFit.scaleDown),
                  const SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                            maxLines: null,
                            'Mount Sinai Expert Guides: Obstetrics And Gynecology, 1st Edition'),
                        const Spacer(),
                        // SizedBox(height: 10,),
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                'by Rhoda Sperling (Editor),',
                                style: TextStyle(
                                    color: Color(0xff666666),
                                    fontFamily: AppFonts.INTER_REGULAR,
                                    fontSize: 13),
                              ),
                            ),
                            const Spacer(),
                            Column(
                              children: [
                                SvgPicture.asset(
                                  AppAssets.HEART_ICON,
                                  color: const Color(0xffF2C94C),
                                  fit: BoxFit.scaleDown,
                                ),
                                const SizedBox(
                                  height: 22,
                                ),
                                const Text(
                                  ' \$2.99',
                                  style: TextStyle(
                                      color: AppColors.BLACK,
                                      fontSize: 12,
                                      fontFamily: AppFonts.INTER_REGULAR),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(height: 20,),
            SizedBox(
              height: 120,
              width: double.infinity,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset(AppAssets.BOOK_IMAGE, fit: BoxFit.scaleDown),
                  const SizedBox(
                    width: 20,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                            maxLines: null,
                            'Mount Sinai Expert Guides: Obstetrics And Gynecology, 1st Edition'),
                        const Spacer(),
                        // SizedBox(height: 10,),
                        Row(
                          children: [
                            const Expanded(
                              child: Text(
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                                'by Rhoda Sperling (Editor),',
                                style: TextStyle(
                                    color: Color(0xff666666),
                                    fontFamily: AppFonts.INTER_REGULAR,
                                    fontSize: 13),
                              ),
                            ),
                            const Spacer(),
                            Column(
                              children: [
                                SvgPicture.asset(
                                  AppAssets.HEART_ICON,
                                  color: const Color(0xffF2C94C),
                                  fit: BoxFit.scaleDown,
                                ),
                                const SizedBox(
                                  height: 22,
                                ),
                                const Text(
                                  ' \$2.99',
                                  style: TextStyle(
                                      color: AppColors.BLACK,
                                      fontSize: 12,
                                      fontFamily: AppFonts.INTER_REGULAR),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
