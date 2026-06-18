import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../add_book_screen/add_book_screen.dart';
class AdminNavigationScreenController extends GetxController {
  final GlobalKey<ScaffoldState> scaffoldkey = GlobalKey<ScaffoldState>();
  Rx<int> selectedIndex = Rx(0);


  // Future<void> addBookByBarcode({
  //   required String isbn,
  //   required double price,
  //   required int quantity,
  // }) async {
  //
  //   try {
  //
  //     isbn = isbn.trim();
  //     isbn = isbn.replaceAll(RegExp(r'[^0-9Xx]'), '');
  //
  //     print("CLEAN ISBN => $isbn");
  //
  //     final url =
  //         "https://www.googleapis.com/books/v1/volumes?q=isbn:$isbn";
  //
  //     final response = await http.get(Uri.parse(url));
  //
  //     print("STATUS => ${response.statusCode}");
  //     print("BODY => ${response.body}");
  //
  //     if (response.statusCode != 200) {
  //       Get.snackbar("Error", "API Error");
  //       return;
  //     }
  //
  //     final data = jsonDecode(response.body);
  //
  //     if (data["items"] == null || data["items"].isEmpty) {
  //
  //       Get.snackbar(
  //         "Not Found",
  //         "No book found for ISBN: $isbn",
  //       );
  //
  //       return;
  //     }
  //
  //     final volumeInfo = data["items"][0]["volumeInfo"];
  //
  //     final String title = volumeInfo["title"] ?? "";
  //
  //     final String author =
  //     volumeInfo["authors"] != null
  //         ? volumeInfo["authors"][0]
  //         : "Unknown";
  //
  //     final String description =
  //         volumeInfo["description"] ?? "";
  //
  //     final String image =
  //         volumeInfo["imageLinks"]?["thumbnail"] ?? "";
  //
  //     await FirebaseFirestore.instance
  //         .collection("books")
  //         .add({
  //       "isbn": isbn,
  //       "title": title,
  //       "author": author,
  //       "description": description,
  //       "image": image,
  //       "price": price,
  //       "quantity": quantity,
  //       "createdAt": Timestamp.now(),
  //     });
  //
  //     Get.snackbar(
  //       "Success",
  //       "Book added successfully",
  //     );
  //
  //   } catch (e) {
  //
  //     print(e);
  //
  //     Get.snackbar(
  //       "Error",
  //       e.toString(),
  //     );
  //   }
  // }


  Future<void> addBookByBarcode({
    required String isbn,

  }) async {

    try {

      isbn = isbn.trim();

      final url =
          "https://openlibrary.org/api/books?bibkeys=ISBN:$isbn&format=json&jscmd=data";

      final response = await http.get(Uri.parse(url));

      if (response.statusCode != 200) {

        Get.snackbar("Error", "API Error");

        Get.to(
              () => AddBookScreen(
            isbn: isbn,

          ),
        );

        return;
      }

      final data = jsonDecode(response.body);

      final bookKey = "ISBN:$isbn";

      /// 🔥 BOOK NOT FOUND
      if (data[bookKey] == null) {

        Get.snackbar(
          "Not Found",
          "Please add manually",
        );

        Get.to(
              () => AddBookScreen(
            isbn: isbn,

          ),
        );

        return;
      }

      final book = data[bookKey];


      print("book>>>${jsonEncode(book)}");
      final String title = book["title"] ?? "";

      final String author =
      (book["authors"] != null &&
          book["authors"].isNotEmpty)
          ? book["authors"][0]["name"]
          : "";

      final String description =
          book["notes"]?.toString() ?? "";

      final String image =
          book["cover"]?["medium"] ??
              book["cover"]?["small"] ??
              "";

      /// 🔥 OPEN PREFILLED SCREEN
      Get.to(
            () => AddBookScreen(
          isbn: isbn,
          title: title,
          author: author,
          description: description,
         networkImage: image,

        ),
      );

    } catch (e) {

      print(e);

      Get.to(
            () => AddBookScreen(
          isbn: isbn,

        ),
      );
    }
  }
  }
