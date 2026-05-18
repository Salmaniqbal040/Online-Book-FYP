import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/home_screen/home_screen.dart';
import 'package:online_book_shop_fyp/screens/login_screen/login_screen_controller.dart';
import 'package:online_book_shop_fyp/screens/navigation_screen/navigation_screen.dart';
import 'package:online_book_shop_fyp/screens/signup_screen/signup_screen.dart';

import '../../utils/constants.dart';
import '../../widgets/customBigButton.dart';
import '../../widgets/customtextfield.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final _controller = Get.put(LoginScreenController());

  @override
  build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 27, right: 27),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 100),
                Center(child: SvgPicture.asset(AppAssets.LOGO_NEW,height: 156,)),
                const SizedBox(height: 68),

                Column(
                  children: [
                    CustomTextField(
                      controller: _controller.emailController,
                      hintText: 'Email',
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: _controller.passwordController,
                      hintText: 'Password',
                      isPassword: true,
                      // line: 1,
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
                          color: AppColors.NEWOFF,
                          fontSize: 13,
                          fontFamily: AppFonts.INTER_REGULAR,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomBigButton(
                      text: 'Login',
                      onTap: () => _controller.login(),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    const Text(
                      AppString.DONOTACCOUNT,
                      style: TextStyle(
                        color: AppColors.CREAM,
                        fontSize: 13,
                        fontFamily: AppFonts.INTER_REGULAR,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Get.to(() => const SignUpScreen());
                      },
                      child: const Text(
                        ' Create an account',
                        style: TextStyle(
                          color: AppColors.NEWOFF,
                          fontSize: 13,
                          fontFamily: AppFonts.INTER_REGULAR,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
