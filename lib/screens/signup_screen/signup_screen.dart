import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/home_screen/home_screen.dart';
import 'package:online_book_shop_fyp/screens/login_screen/login_screen.dart';
import 'package:online_book_shop_fyp/screens/signup_screen/signup_screen_controller.dart';

import '../../utils/constants.dart';
import '../../widgets/customBigButton.dart';
import '../../widgets/customtextfield.dart';
import '../navigation_screen/navigation_screen.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(SignUpScreenController());
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: GetBuilder<SignUpScreenController>(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.only(left: 27, right: 27),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(height: 80),
                  //Center(child: Image.asset(AppAssets.PEN_LOGO)),
                  Column(
                    children: [
                      GestureDetector(
                        onTap: () => controller.showDialoge(),
                        child: Container(
                          height: 100,
                          width: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.grey),
                          ),
                          child: controller.image != null
                              ? ClipRRect(
                                  borderRadius: BorderRadiusGeometry.circular(60),
                                  child: Image.file(
                                    controller.image!,
                                    fit: BoxFit.cover,
                                  ),
                                )
                              : Icon(
                                  Icons.person,
                                  size: 32,
                                  color: AppColors.LIGHT_GREY_N,
                                ),
                        ),
                      ),
                        SizedBox(height: 8),
                      const Text(
                        'Add Image',
                        style: TextStyle(
                          color: AppColors.CREAM,
                          fontSize: 14,
                          fontFamily: AppFonts.INTER_REGULAR,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 35),
                  Column(
                    children: [
                      CustomTextField(
                        controller: controller.userNameController,
                        hintText: 'User Name',
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        controller: controller.emailController,
                        hintText: 'Email',
                      ),
                      const SizedBox(height: 20),
                      CustomTextField(
                        controller: controller.passwordController,
                        hintText: 'Password',
                        isPassword: true,
                        svgPicture: SvgPicture.asset(
                          AppAssets.LOCK_ICON,
                          fit: BoxFit.scaleDown,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Column(
                    children: [
                      CustomBigButton(
                        text: 'Sign Up',
                        onTap: () => controller.signUp(),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'You have account?',
                            style: TextStyle(
                              color: AppColors.CREAM,
                              fontSize: 13,
                              fontFamily: AppFonts.INTER_REGULAR,
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Get.to(LoginScreen()),
                            child: Container(
                              decoration: const BoxDecoration(
                                border: Border(
                                  bottom: BorderSide(color: AppColors.NEWOFF),
                                ),
                              ),
                              child: const Text(
                                ' Signin Here',
                                style: TextStyle(
                                  color: AppColors.NEWOFF,
                                  fontSize: 13,
                                  fontFamily: AppFonts.INTER_REGULAR,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
