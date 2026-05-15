import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

import '../../widgets/customtextfield.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 23, right: 23),
          child: Column(
            children: [
              const SizedBox(height: 28),
              Row(
                children: [
                  InkWell(
                      onTap: () {
                        Get.back();
                      },
                      child: const Icon(Icons.arrow_back_ios)),
                  const SizedBox(
                    width: 12,
                  ),
                  const Text(
                    'Change  Password',
                    style: TextStyle(
                        color: AppColors.BROWN,
                        fontSize: 24,
                        fontFamily: AppFonts.INTER_Medium),
                  )
                ],
              ),
              SizedBox(height: 35),
              CustomTextField(
                hintText: 'Current Password',
                //isPassword: true,
                svgPicture: SvgPicture.asset(
                  AppAssets.LOCK_ICON,
                  fit: BoxFit.scaleDown,
                ),
              ),
              SizedBox(height: 20),
              CustomTextField(
                hintText: 'New Password',
                //isPassword: true,
                svgPicture: SvgPicture.asset(
                  AppAssets.LOCK_ICON,
                  fit: BoxFit.scaleDown,
                ),
              ),
              SizedBox(height: 20),
              CustomTextField(
                hintText: 'Confirm Password',
                //isPassword: true,
                svgPicture: SvgPicture.asset(
                  AppAssets.LOCK_ICON,
                  fit: BoxFit.scaleDown,
                ),
              ),
              SizedBox(height: 20),
              CustomBigButton(text: 'Save'),
            ],
          ),
        ),
      ),
    );
  }
}
