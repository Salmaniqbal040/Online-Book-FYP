import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:online_book_shop_fyp/screens/profile_screen/profile_screen_controller.dart';
import 'package:online_book_shop_fyp/widgets/book_details.dart';

import '../../utils/constants.dart';
import '../../utils/user_controller.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final _controller = Get.put(ProfileScreenController());
  final UserController controller = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.BACKGROUNDCOLOR,
      key: _controller.scaffoldkey,
      body: GetBuilder<UserController>(
        builder: (controller) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 144,
                  decoration: const BoxDecoration(
                    color: AppColors.DEEP_BLUE,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(15),
                      bottomRight: Radius.circular(15),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.all(
                            Radius.circular(12),
                          ),
                          child: Container(
                            height: 85,
                            width: 85,
                            decoration: BoxDecoration(
                              color: const Color(0xffEDF1FA),
                              borderRadius: BorderRadius.circular(25),
                            ),
                            child: ClipRRect(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(25),
                              ),
                              child: controller.user?.image?.isNotEmpty == true
                                  ? Image.network(
                                controller.user!.image!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return const Icon(
                                    Icons.person,
                                    size: 50,
                                  );
                                },
                              )
                                  : const Icon(
                                Icons.person,
                                size: 50,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 26),
                        Padding(
                          padding: EdgeInsets.only(top: 30),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                controller.user?.userName ?? "",
                                style: TextStyle(
                                  color: AppColors.WHITE,
                                  fontFamily: AppFonts.INTER_Medium,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 8),

                              Text(
                                controller.user?.email ?? "",
                                style: TextStyle(
                                  color: AppColors.WHITE,
                                  fontFamily: AppFonts.INTER_Medium,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                const Padding(
                  padding: EdgeInsets.only(left: 27),
                  child: Text(
                    'Order',
                    style: TextStyle(
                      color: AppColors.NEWOFF,
                      fontSize: 24,
                      fontFamily: AppFonts.INTER_Medium,
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 55),
                  child: Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: () => _controller.selectIndex(0),
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 4,
                                  color: _controller.selectedIndex.value == 0
                                      ? AppColors.NEWOFF
                                      : Colors.transparent,
                                ),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                top: 15,
                                bottom: 10,
                              ),
                              child: Center(
                                child: Text(
                                  'Active',
                                  style: TextStyle(
                                    color: _controller.selectedIndex.value == 0
                                        ? AppColors.NEWOFF
                                        : AppColors.LIGHT_GREY_N,
                                    fontSize: 18,
                                    fontFamily: AppFonts.INTER_REGULAR,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        InkWell(
                          onTap: () => _controller.selectIndex(1),

                          // onTap: () {
                          // //   // _controller.selectPending();
                          // //   // print('object');
                          // // },
                          child: Container(
                            height: 50,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 4,
                                  color: _controller.selectedIndex.value == 1
                                      ? AppColors.NEWOFF
                                      : Colors.transparent,
                                ),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                top: 15,
                                bottom: 10,
                              ),
                              child: Center(
                                child: Text(
                                  'Pending',
                                  style: TextStyle(
                                    color: _controller.selectedIndex.value == 1
                                        ? AppColors.NEWOFF
                                        : AppColors.LIGHT_GREY_N,
                                    fontSize: 18,
                                    fontFamily: AppFonts.INTER_REGULAR,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        InkWell(
                          onTap: () => _controller.selectIndex(2),

                          // onTap: () {
                          //   // _controller.selectCancel();
                          //   // print('object');
                          // },
                          child: Container(
                            // height: 50,
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  width: 4,
                                  color: _controller.selectedIndex.value == 2
                                      ? AppColors.NEWOFF
                                      : Colors.transparent,
                                ),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.only(
                                top: 15,
                                bottom: 10,
                              ),
                              child: Center(
                                child: Text(
                                  'Cancel',
                                  style: TextStyle(
                                    color: _controller.selectedIndex.value == 2
                                        ? AppColors.NEWOFF
                                        : AppColors.LIGHT_GREY_N,
                                    fontSize: 18,
                                    fontFamily: AppFonts.INTER_REGULAR,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                GetBuilder<ProfileScreenController>(
                  builder: (controller) {
                    if (controller.isLoadingOrders) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (controller.filteredOrders.isEmpty) {
                      return const Center(
                        child: Text(
                          "No Orders Found",
                          style: TextStyle(
                            color: AppColors.NEWOFF,
                            fontSize: 24,
                          ),
                        ),
                      );
                    }

                    return ListView.builder(
                      itemCount: controller.filteredOrders.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final order = controller.filteredOrders[index];

                        /// first book from order
                        final item = order.items.first;

                        return BookDetails(
                          id: item.bookId,
                          isquantity: true,
                          imageUrl: item.image,
                          quantity: item.quantity.toString(),
                          name: item.name,
                          price: item.price.toString(),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
