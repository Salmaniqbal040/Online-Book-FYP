import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:online_book_shop_fyp/admin_flow_screens/add_book_screen/add_book_screen_controller.dart';
import 'package:online_book_shop_fyp/utils/constants.dart';
import 'package:online_book_shop_fyp/widgets/customBigButton.dart';
import '../../models/category_model.dart';
import '../../models/subcategory_model.dart';
import '../../widgets/customtextfield.dart';

class AddBookScreen extends StatelessWidget {
  AddBookScreen({super.key, this.title, this.author, this.description, this.networkImage, this.isbn, });
  final String? title;
  final String? author;
  final String? description;
  final String? networkImage;
  final String? isbn;
  final _controller = Get.put(AddBookScreenController());

  @override
  Widget build(BuildContext context) {

    _controller.networkImage = networkImage;
    _controller.bookNameController.text = title ?? "";

    _controller.bookAuthController.text = author ?? "";

    _controller.descriptionController.text =
        description ?? "";
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColors.BACKGROUNDCOLOR,
        body: GetBuilder<AddBookScreenController>(
          builder: (context) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Opacity(
                          opacity: 0,
                          child: GestureDetector(
                            onTap: () => Get.back(),
                            child: Icon(Icons.arrow_back_ios_new_rounded,color: AppColors.DEEP_BLUE,),
                          ),
                        ),
                        Text(
                          'Add Book',
                          style: TextStyle(
                            fontSize: 24,
                            fontFamily: AppFonts.INTER_BOLD,
                            color: AppColors.NEWOFF,
                          ),
                        ),
                        Opacity(
                          opacity: 0,
                          child: Icon(Icons.arrow_back_ios_new_rounded),
                        ),
                      ],
                    ),
                    SizedBox(height: 15),
                    GestureDetector(
                      onTap: () => _controller.showDialoge(),
                      child: Container(
                        height: 90,
                        width: 90,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.grey),
                        ),
                        child:_controller.image != null

                        /// 🔥 LOCAL IMAGE
                            ? ClipRRect(
                          borderRadius:
                          BorderRadius.circular(60),

                          child: Image.file(
                            _controller.image!,
                            fit: BoxFit.cover,
                          ),
                        )

                        /// 🔥 API IMAGE
                            : _controller.networkImage != null &&
                            _controller.networkImage!.isNotEmpty

                            ? ClipRRect(
                          borderRadius:
                          BorderRadius.circular(60),

                          child: Image.network(
                            _controller.networkImage!,
                            fit: BoxFit.cover,
                          ),
                        )

                            : const Icon(
                          Icons.book,
                          size: 40,
                        ),
                      ),
                    ),
                    Column(
                      spacing: 10,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Book Name',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: AppFonts.INTER_Medium,
                            color: AppColors.CREAM,
                          ),
                        ),
                        CustomTextField(hintText: 'Enter Book Name',controller: _controller.bookNameController,),
                        Text(
                          'Book Author',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: AppFonts.INTER_Medium,
                            color: AppColors.CREAM,
                          ),
                        ),
                        CustomTextField(hintText: 'Enter Book Author Name',controller: _controller.bookAuthController),
                        Text(
                          'Price',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: AppFonts.INTER_Medium,
                            color: AppColors.CREAM,
                          ),
                        ),
                        CustomTextField(hintText: 'Enter Book Price Name',controller: _controller.priceController),
                        Text(
                          'Stock',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: AppFonts.INTER_Medium,
                            color: AppColors.CREAM,
                          ),
                        ),
                        CustomTextField(hintText: 'Enter Book Stock',controller: _controller.stockController),
                        Text(
                          'Select Category',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: AppFonts.INTER_Medium,
                            color: AppColors.CREAM,
                          ),
                        ),
                        GetBuilder<AddBookScreenController>(
                          builder: (controller) {
                            if (_controller.isLoading) {
                              return const CircularProgressIndicator(
                                color: AppColors.BROWN,
                              );
                            }

                            return DropdownButtonFormField<CategoryModel>(
                              value: controller.selectedCategory,
                              hint: const Text('Select Category'),
                              items: controller.categories.map((category) {
                                return DropdownMenuItem<CategoryModel>(
                                  value: category,
                                  child: Text(
                                    category.name ?? '',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontFamily: AppFonts.INTER_REGULAR,
                                      color: AppColors.CREAM,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: controller.onCategoryChanged,
                              decoration: InputDecoration(
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide: BorderSide(
                                    color: AppColors.GREY,
                                    width: 1,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(4),
                                  borderSide: BorderSide(
                                    color: AppColors.GREY,
                                    width: 1,
                                  ),
                                ),
                                border: OutlineInputBorder(
                                  borderSide: BorderSide(color: AppColors.GREY),
                                  borderRadius: BorderRadius.circular(4),
                                ),
                              ),
                            );
                          },
                        ),

                        if (_controller.selectCat?.isNotEmpty == true)
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            spacing: 10,
                            children: [
                              Text(
                                'Select SubCategory',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: AppFonts.INTER_Medium,
                                  color: AppColors.CREAM,
                                ),
                              ),
                              GetBuilder<AddBookScreenController>(
                                builder: (controller) {
                                  if (_controller.isLoading) {
                                    return const CircularProgressIndicator(
                                      color: AppColors.NEWOFF,
                                    );
                                  }

                                  return DropdownButtonFormField<
                                    SubCategoryModel
                                  >(
                                    value: controller.selectedSubCategory,
                                    hint: const Text('Select Category'),
                                    items: controller.subcategories.map((
                                      category,
                                    ) {
                                      return DropdownMenuItem<SubCategoryModel>(
                                        value: category,
                                        child: Text(
                                          category.name ?? '',
                                          style: TextStyle(
                                            fontSize: 17,
                                            fontFamily: AppFonts.INTER_REGULAR,
                                            color: AppColors.CREAM,
                                          ),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: controller.onSubCategoryChanged,
                                    decoration: InputDecoration(
                                      enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: BorderSide(
                                          color: AppColors.GREY,
                                          width: 1,
                                        ),
                                      ),
                                      focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(4),
                                        borderSide: BorderSide(
                                          color: AppColors.GREY,
                                          width: 1,
                                        ),
                                      ),
                                      border: OutlineInputBorder(
                                        borderSide: BorderSide(
                                          color: AppColors.GREY,
                                        ),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ],
                          ),
                        Text(
                          'Description',
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: AppFonts.INTER_Medium,
                            color: AppColors.CREAM,
                          ),
                        ),
                        CustomTextField(
                          hintText: 'Enter Book Description',
                          line: 5,
                            controller: _controller.descriptionController
                        ),

                        CustomBigButton(text: 'Add Book',
                          onTap: ()=> _controller.addBook(),
                        ),
                        SizedBox(height: 20,),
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
