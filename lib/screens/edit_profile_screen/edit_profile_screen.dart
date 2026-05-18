import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';

import '../../widgets/customtextfield.dart';
import '../change_password_screen/change_password_screen.dart';

class EditProfileScreen extends StatelessWidget {
  const EditProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 23, right: 23),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 28),
              Row(
                children: [
                  InkWell(
                    onTap: () {
                      Get.back();
                    },
                    child: const Icon(
                      Icons.arrow_back_ios,
                      color: AppColors.DEEP_BLUE,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Edit Profile',
                    style: TextStyle(
                      color: AppColors.NEWOFF,
                      fontSize: 24,
                      fontFamily: AppFonts.INTER_Medium,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 29),
              ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(12)),
                child: Container(
                  height: 85,
                  width: 85,
                  decoration: BoxDecoration(
                    color: const Color(0xffEDF1FA),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Image.asset(AppAssets.EMOJI),
                ),
              ),
              SizedBox(height: 23),
              CustomTextField(
                hintText: 'User Name',
                svgPicture: SvgPicture.asset(
                  AppAssets.USER_ICON,
                  fit: BoxFit.scaleDown,
                ),
              ),
              SizedBox(height: 20),
              CustomTextField(
                hintText: 'Email',
                svgPicture: SvgPicture.asset(
                  AppAssets.EMAIL_ICON,
                  fit: BoxFit.scaleDown,
                ),
              ),
              SizedBox(height: 16),
              InkWell(
                onTap: () {
                  Get.to(() => ChangePasswordScreen());
                },
                child: Text(
                  'Change  password?',
                  style: TextStyle(color: AppColors.CREAM, fontSize: 16),
                ),
              ),
              SizedBox(height: 25),
              CustomBigButton(text: 'Save'),
            ],
          ),
        ),
      ),
    );
  }
}
