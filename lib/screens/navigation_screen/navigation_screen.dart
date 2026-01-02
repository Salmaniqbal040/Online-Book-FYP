import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/screens/cart_screen/cart_screen.dart';
import 'package:online_book_shop_fyp/screens/drawer_screen/drawer_screen.dart';

import '../../utils/constants.dart';
import '../edit_profile_screen/edit_profile_screen.dart';
import '../favourite_screen/favourite_screen.dart';
import '../home_screen/home_screen.dart';
import '../profile_screen/profile_screen.dart';
import 'navigation_screen_controller.dart';

class NavigationScreen extends StatelessWidget {
  NavigationScreen({super.key});

  final _controller = Get.put(NavigationScreenController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.WHITE,
      key: _controller.scaffoldkey,
      //drawer: const CustomDrawer(),
      body: Obx(
        () => SafeArea(
          child: ColoredBox(
            color: _controller.selectedIndex.value == 3
                ? AppColors.BROWN
                : AppColors.WHITE,
            child: Column(
              children: [
                // const SizedBox(height: 16),
                Padding(
                  padding: EdgeInsets.only(left: 20, right: 20, top: 16),
                  child: Row(
                    children: [
                      GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _controller.scaffoldkey.currentState
                              ?.openDrawer(),
                          child: _controller.selectedIndex.value == 3
                              ? InkWell(
                                  onTap: () {
                                    Get.to(() => DrawerScreen());
                                  },
                                  child: SvgPicture.asset(
                                    AppAssets.MENU_ICON,
                                    color: AppColors.WHITE,
                                    fit: BoxFit.scaleDown,
                                    height: 24,
                                    width: 24,
                                  ),
                                )
                              : InkWell(
                                  onTap: () {
                                    Get.to(() => DrawerScreen());
                                  },
                                  child: SvgPicture.asset(
                                    AppAssets.MENU_ICON,
                                    fit: BoxFit.scaleDown,
                                    height: 24,
                                    width: 24,
                                  ),
                                )),
                      const SizedBox(
                        width: 14,
                      ),
                      Obx(
                        () => _controller.selectedIndex.value == 0
                            ? const Text(
                                'Home',
                                style: TextStyle(
                                    color: AppColors.BROWN,
                                    fontSize: 24,
                                    fontFamily: AppFonts.INTER_Medium),
                              )
                            : const SizedBox.shrink(),
                      ),
                      Obx(
                        () => _controller.selectedIndex.value == 1
                            ? const Text(
                                'Cart',
                                style: TextStyle(
                                    color: AppColors.BROWN,
                                    fontSize: 24,
                                    fontFamily: AppFonts.INTER_Medium),
                              )
                            : const SizedBox.shrink(),
                      ),
                      Obx(
                        () => _controller.selectedIndex.value == 2
                            ? const Text(
                                'Favourite',
                                style: TextStyle(
                                    color: AppColors.BROWN,
                                    fontSize: 24,
                                    fontFamily: AppFonts.INTER_Medium),
                              )
                            : const SizedBox.shrink(),
                      ),
                      Obx(
                        () => _controller.selectedIndex.value == 3
                            ? const Text(
                                'Profile',
                                style: TextStyle(
                                    color: AppColors.WHITE,
                                    fontSize: 24,
                                    fontFamily: AppFonts.INTER_Medium),
                              )
                            : const SizedBox.shrink(),
                      ),

                     // const Spacer(),
                      //SvgPicture.asset(AppAssets.SEARCH_ICON),


                      Row(
                        children: [
                          Obx(
                            () => _controller.selectedIndex.value == 2
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      InkWell(
                                          onTap: () {},
                                          child: const Text(
                                            'Edit',
                                            style: TextStyle(
                                                color: AppColors.BROWN,
                                                fontSize: 14,
                                                fontFamily:
                                                    AppFonts.INTER_REGULAR),
                                          )),
                                      const SizedBox(width: 16),
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Obx(
                            () => _controller.selectedIndex.value == 3
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      InkWell(
                                          onTap: () {
                                            Get.to(() => EditProfileScreen());
                                          },
                                          child: const Text(
                                            'Edit',
                                            style: TextStyle(
                                                color: AppColors.WHITE,
                                                fontSize: 14,
                                                fontFamily:
                                                    AppFonts.INTER_REGULAR),
                                          )),
                                      const SizedBox(width: 16),
                                    ],
                                  )
                                : const SizedBox.shrink(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: IndexedStack(
                    index: _controller.selectedIndex.value,
                    children: [
                       HomeScreen(),
                       CartScreen(),
                      const FavouriteScreen(),
                      ProfileScreen(),
                    ],
                  ),
                ),
                Container(
                  height: 83,
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  decoration: const BoxDecoration(
                      color: AppColors.WHITE,
                      border: Border(
                          top: BorderSide(width: 1, color: Color(0xff979797)))),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _controller.selectedIndex.value = 0,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                _controller.selectedIndex.value == 0
                                    ? AppAssets.SELECTED_HOME_ICON
                                    : AppAssets.UNSELECTED_HOME_ICON,
                                fit: BoxFit.scaleDown,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text(
                                'Home',
                                style: TextStyle(
                                    color: _controller.selectedIndex.value == 0
                                        ? AppColors.BROWN
                                        : AppColors.LIGHT_GREY,
                                    fontSize: 10,
                                    fontFamily: AppFonts.INTER_REGULAR),
                              )
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _controller.selectedIndex.value = 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                _controller.selectedIndex.value == 1
                                    ? AppAssets.SELECTED_CHART_ICON
                                    : AppAssets.UNSELECTED_CHART_ICON,
                                fit: BoxFit.scaleDown,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text(
                                'Cart',
                                style: TextStyle(
                                    color: _controller.selectedIndex.value == 1
                                        ? AppColors.BROWN
                                        : AppColors.LIGHT_GREY,
                                    fontSize: 10,
                                    fontFamily: AppFonts.INTER_REGULAR),
                              )
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _controller.selectedIndex.value = 2,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                _controller.selectedIndex.value == 2
                                    ? AppAssets.SELECTED_HEART_ICON
                                    : AppAssets.UNSELECTED_HEART_ICON,
                                fit: BoxFit.scaleDown,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text(
                                'Favourite',
                                style: TextStyle(
                                    color: _controller.selectedIndex.value == 2
                                        ? AppColors.BROWN
                                        : AppColors.LIGHT_GREY,
                                    fontSize: 10,
                                    fontFamily: AppFonts.INTER_REGULAR),
                              )
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () => _controller.selectedIndex.value = 3,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SvgPicture.asset(
                                _controller.selectedIndex.value == 3
                                    ? AppAssets.SELECTED_PROFILE_ICON
                                    : AppAssets.UNSELECTED_PROFILE_ICON,
                                fit: BoxFit.scaleDown,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text(
                                'Profile',
                                style: TextStyle(
                                    color: _controller.selectedIndex.value == 3
                                        ? AppColors.BROWN
                                        : AppColors.LIGHT_GREY,
                                    fontSize: 10,
                                    fontFamily: AppFonts.INTER_REGULAR),
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    ;
  }
}
