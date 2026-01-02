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
  build(BuildContext context)  {
    return Scaffold(
      backgroundColor: AppColors.WHITE,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 27, right: 27),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(
                  height: 100,
                ),
                Center(child: Image.asset(AppAssets.PEN_LOGO)),
                const SizedBox(
                  height: 35,
                ),
                Container(
                  height: 50,
                  decoration: BoxDecoration(
                      color: AppColors.LIGHT_BROWN,
                      borderRadius: BorderRadius.circular(4)),
                  child: Padding(
                    padding: const EdgeInsets.only(right: 73, left: 59),
                    child: Row(
                      children: [
                        SvgPicture.asset(AppAssets.GOOGLE_ICON),
                        const SizedBox(
                          width: 23,
                        ),
                        const Text(
                          AppString.LOGIN_WITH_GOOGLE,
                          style: TextStyle(
                              color: AppColors.WHITE,
                              fontSize: 17,
                              fontFamily: AppFonts.INTER_REGULAR),
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 1,
                        color: AppColors.GREY,
                      ),
                    ),
                    const SizedBox(
                      width: 23,
                    ),
                    const Text(
                      'Or',
                      style: TextStyle(
                          color: AppColors.BLACK,
                          fontSize: 17,
                          fontFamily: AppFonts.INTER_REGULAR),
                    ),
                    const SizedBox(
                      width: 23,
                    ),
                    Expanded(
                      child: Container(
                        height: 1,
                        color: AppColors.GREY,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  controller: _controller.emailController,
                  decoration: InputDecoration(
                    hintText: 'Email',
                    hintStyle: TextStyle(
                        color: AppColors.BLACK.withOpacity(.50),
                        fontSize: 17,
                        fontFamily: AppFonts.INTER_REGULAR),
                    prefixIcon: SvgPicture.asset(
                      AppAssets.EMAIL_ICON,
                      fit: BoxFit.scaleDown,
                    ),
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide:
                            const BorderSide(color: AppColors.GREY, width: 1)),
                    focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(4),
                        borderSide:
                            const BorderSide(color: AppColors.GREY, width: 1)),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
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
                const SizedBox(
                  height: 20,
                ),
                Align(alignment: Alignment.topLeft,
                  child: Text(
                    'Forgot password?',
                    style: TextStyle(
                        color: AppColors.BLACK.withOpacity(.50),
                        fontSize: 17,
                        fontFamily: AppFonts.INTER_REGULAR),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                CustomBigButton(
                  text: 'Login',
                  onTap: ()=> _controller.login(),
                ),
                const SizedBox(
                  height: 15,
                ),
                 Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      AppString.DONOTACCOUNT,
                      style: TextStyle(
                          color: AppColors.BLACK,
                          fontSize: 13,
                          fontFamily: AppFonts.INTER_REGULAR),
                    ),
                    InkWell( onTap: (){
                      Get.to(()=>const SignUpScreen());
                    },
                      child: const Text(
                       ' Create an account',
                        style: TextStyle(
                            color: AppColors.BROWN,
                            fontSize: 13,
                            fontFamily: AppFonts.INTER_REGULAR),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
