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
      backgroundColor: AppColors.WHITE,
      body: SafeArea(
        child: GetBuilder<SignUpScreenController>(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.only(left: 27, right: 27),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 100),
                    //Center(child: Image.asset(AppAssets.PEN_LOGO)),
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
                                  fit: BoxFit.scaleDown,
                                ),
                              )
                            : Icon(
                                Icons.person,
                                size: 32,
                                color: AppColors.LIGHT_GREY,
                              ),
                      ),
                    ),
                    const SizedBox(height: 35),
                    CustomTextField(
                      controller: controller.userNameController,
                      hintText: 'User Name',
                      svgPicture: SvgPicture.asset(
                        AppAssets.USER_ICON,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: controller.emailController,
                      decoration: InputDecoration(
                        hintText: 'Email',
                        hintStyle: TextStyle(
                          color: AppColors.BLACK.withOpacity(.50),
                          fontSize: 17,
                          fontFamily: AppFonts.INTER_REGULAR,
                        ),
                        prefixIcon: SvgPicture.asset(
                          AppAssets.EMAIL_ICON,
                          fit: BoxFit.scaleDown,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                            color: AppColors.GREY,
                            width: 1,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4),
                          borderSide: const BorderSide(
                            color: AppColors.GREY,
                            width: 1,
                          ),
                        ),
                      ),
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
                    const SizedBox(height: 20),
                    Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        'Forgot password?',
                        style: TextStyle(
                          color: AppColors.BLACK.withOpacity(.50),
                          fontSize: 17,
                          fontFamily: AppFonts.INTER_REGULAR,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    InkWell(
                      onTap: () {
                        controller.signUp();
                        // Get.to(()=>NavigationScreen());
                      },
                      child: CustomBigButton(text: 'Sign Up'),
                    ),
                    const SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'You have account?',
                          style: TextStyle(
                            color: AppColors.BLACK,
                            fontSize: 13,
                            fontFamily: AppFonts.INTER_REGULAR,
                          ),
                        ),
                        GestureDetector(
                          onTap: () => Get.to(LoginScreen()),
                          child: Container(
                            decoration: const BoxDecoration(
                              border: Border(
                                bottom: BorderSide(color: AppColors.BROWN),
                              ),
                            ),
                            child: const Text(
                              ' Signin Here',
                              style: TextStyle(
                                color: AppColors.BROWN,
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
              ),
            );
          },
        ),
      ),
    );
  }
}
