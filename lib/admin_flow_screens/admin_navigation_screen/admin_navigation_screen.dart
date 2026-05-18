import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/admin_flow_screens/add_book_screen/add_book_screen.dart';
import 'package:online_book_shop_fyp/admin_flow_screens/admin_home_screen/admin_home_screen.dart';
import 'package:online_book_shop_fyp/admin_flow_screens/admin_order_history/admin_order_history.dart';
import '../../utils/constants.dart';
import '../scan_screen.dart';
import 'admin_navigation_screen_controller.dart';

class AdminNavigationScreen extends StatelessWidget {
  AdminNavigationScreen({super.key});

  final _controller = Get.put(AdminNavigationScreenController());

  @override
  Widget build(BuildContext context) {
    Widget _buildBody() {
      switch (_controller.selectedIndex.value) {
        case 0:
          return  AdminHomeScreen();
        case 1:
          return  AddBookScreen();
        case 2:
          return  AdminOrderHistory();
        default:
          return const SizedBox.shrink();
      }
    }
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      key: _controller.scaffoldkey,
      //drawer: const CustomDrawer(),
      body: Obx(
        () {
          Widget body;
          switch (_controller.selectedIndex.value) {
            case 0:
              body = AdminHomeScreen();
              break;
            case 1:
              body = AddBookScreen();
              break;
            case 2:
              body =  AdminOrderHistory();
              break;
            default:
              body = const SizedBox.shrink();
          }
        return SafeArea(
          child: ColoredBox(
            color: _controller.selectedIndex.value == 3
                ? AppColors.BROWN
                : AppColors.WHITE,
            child: Column(
              children: [
                Expanded(child: body),
                // Expanded(
                //   child: IndexedStack(
                //     index: _controller.selectedIndex.value,
                //     children: [
                //       AdminHomeScreen(),
                //       AddBookScreen(),
                //       AdminOrderHistory(),
                //
                //       //const FavouriteScreen(),
                //     ],
                //   ),
                // ),
                Container(
                  height: 83,
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  decoration: const BoxDecoration(
                    color: AppColors.BACKGROUNDCOLOR,
                    border: Border(
                      top: BorderSide(width: 1, color: Color(0xff979797)),
                    ),
                  ),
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
                                    ? AppAssets.HOME_SELECTED
                                    : AppAssets.HOME_UNSELECTED,
                                fit: BoxFit.scaleDown,
                              ),
                              const SizedBox(height: 3),
                              Text(
                                'Home',
                                style: TextStyle(
                                  color: _controller.selectedIndex.value == 0
                                      ? AppColors.NEWOFF
                                      : AppColors.LIGHT_GREY_N,
                                  fontSize: 10,
                                  fontFamily: AppFonts.INTER_REGULAR,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () async {

                            final String? barcode = await Get.to(
                                  () => const ScanBookScreen(),
                            );

                            /// If no barcode scanned
                            if (barcode == null) return;

                           // _controller.selectedIndex.value = 1;

                            /// 🔥 Add Book
                            print('object>>>>>>>>>>>>>>$barcode');
                            await _controller.addBookByBarcode(
                              isbn: barcode,

                            );
                            print('object>>>>>>>>>>>>>>$barcode');
                            /// 🔥 Return Back
                          //  Get.back();
                          },

                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.all(7),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: _controller.selectedIndex.value == 1
                                      ? AppColors.BACKGROUNDCOLOR
                                      : Colors.transparent,
                                  border: Border.all(
                                    color: _controller.selectedIndex.value == 1
                                        ? Colors.transparent
                                        : AppColors.LIGHT_GREY_N,
                                  ),
                                ),
                                child: Icon(
                                  Icons.add_rounded,
                                  color: _controller.selectedIndex.value == 1
                                      ? AppColors.LIGHT_GREY_N
                                      : AppColors.NEWOFF,
                                ),
                              ),
                              // SvgPicture.asset(
                              //   _controller.selectedIndex.value == 1
                              //       ? AppAssets.SELECTED_CHART_ICON
                              //       : AppAssets.UNSELECTED_CHART_ICON,
                              //   fit: BoxFit.scaleDown,
                              // ),
                              const SizedBox(height: 3),
                              Text(
                                'Add Book',
                                style: TextStyle(
                                  color: _controller.selectedIndex.value == 1
                                      ? AppColors.NEWOFF
                                      : AppColors.LIGHT_GREY_N,
                                  fontSize: 10,
                                  fontFamily: AppFonts.INTER_REGULAR,
                                ),
                              ),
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
                              Image.asset(
                                _controller.selectedIndex.value == 2
                                    ? AppAssets.SELECTED_ORDER_ICON
                                    : AppAssets.UNSELECTED_ORDER_ICON,
                                fit: BoxFit.scaleDown,
                                height: 22,
                                color: AppColors.DEEP_BLUE,
                              ),
                              // SvgPicture.asset(
                              //   _controller.selectedIndex.value == 2
                              //       ? AppAssets.SELECTED_HEART_ICON
                              //       : AppAssets.UNSELECTED_HEART_ICON,
                              //   fit: BoxFit.scaleDown,
                              // ),
                              const SizedBox(height: 3),
                              Text(
                                'Orders',
                                style: TextStyle(
                                  color: _controller.selectedIndex.value == 2
                                      ? AppColors.NEWOFF
                                      : AppColors.LIGHT_GREY_N,
                                  fontSize: 10,
                                  fontFamily: AppFonts.INTER_REGULAR,
                                ),
                              ),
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
        );}
      ),
    );
  }
}
