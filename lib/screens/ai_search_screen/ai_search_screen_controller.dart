import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:online_book_shop_fyp/utils/base_controller.dart';

import '../../models/book_model.dart';
import '../ai_suggestion_books/ai_suggestion_books.dart';

class AiSearchScreenController extends GetxController {
  final TextEditingController searchController = TextEditingController();
  BaseController _baseController = BaseController(Get.context, () {});

  bool isLoading = false;
  String errorMessage = '';

  List<BookModel> recommendedBooks = [];
  List<BookModel> allBooks = [];

  Future<void> fetchAllBooks() async {
    final snapshot = await FirebaseFirestore.instance.collection('books').get();

    allBooks = snapshot.docs
        .map((doc) => BookModel.fromJson(doc.data()))
        .toList();
    print('allBooks?>>>>>>>>>>>>>>${allBooks.length}');
    update();
  }

  /// 🔹 BUILD PROMPT
  String buildPrompt(String userInput) {
    final bookData = allBooks
        .map((b) {
          return '''
ID: ${b.id}
Title: ${b.name}
Author: ${b.author}
Category: ${b.categoryId}
Description: ${b.description}
''';
        })
        .join('\n');

    return '''
You are a smart book recommendation AI.

USER REQUIREMENT:
"$userInput"

AVAILABLE BOOKS:
$bookData

TASK:
Recommend the most relevant books based on user requirement.

RULES:
- Return ONLY book IDs
- Maximum 5 IDs
- Response MUST be valid JSON
- No explanation

FORMAT:
{
  "recommended_ids": ["id1", "id2"]
}
''';
  }

  /// 🔹 MAIN FUNCTION
  Future<void> getRecommendedBooks() async {
    // ✅ TextField validation
    if (searchController.text.trim().isEmpty) {
      Get.snackbar(
        'Input Required',
        'Please describe what kind of book you need',
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
      return;
    }

    try {
      _baseController.showProgress();
      update();

      // Fetch all books from Firestore
      await fetchAllBooks();

      if (allBooks.isEmpty) {
        throw 'No books found in database';
      }

      // Build prompt for AI
      final prompt = buildPrompt(searchController.text.trim());

      // Call Gemini API
      final response = await http.post(
        Uri.parse(
          'https://generativelanguage.googleapis.com/v1beta/models/gemini-2.5-flash:generateContent?key=AIzaSyDMNyBUY8u78N41b09HsWx5GMrO7_3kQ_0',
        ),
        
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "contents": [
            {
              "parts": [
                {"text": prompt},
              ],
            },
          ],
        }),
      );

      final data = jsonDecode(response.body);
      debugPrint('AI raw response: ${response.body}');

      final aiText = data['candidates'][0]['content']['parts'][0]['text'];

      try {
        String cleanedText = aiText
            .replaceAll('```json', '')
            .replaceAll('```', '')
            .trim();
        final decoded = jsonDecode(cleanedText);
        final ids = List<String>.from(decoded['recommended_ids']);

        ///  Fetch books by IDs
        await _fetchBooksByIds(ids);

        /// Navigate to suggestions screen
        _baseController.hideProgress();

        Get.to(()=> AiSuggestionBooks(books: recommendedBooks));
        searchController.clear();
      } catch (e) {
        Get.snackbar('Error', 'AI response is invalid JSON.');
        debugPrint('Decoding error: $e');
      }
    } catch (e) {
      Get.snackbar('AI Error', e.toString());
      debugPrint(e.toString());
    } finally {
      _baseController.hideProgress();
      update();
    }
  }

  /// 🔹 FETCH BOOKS FROM FIREBASE

  Future<void> _fetchBooksByIds(List<String> ids) async {
    recommendedBooks.clear();
    if (ids.isEmpty) return;

    final snapshot = await FirebaseFirestore.instance
        .collection('books')
        .where('id', whereIn: ids)
        .get();

    recommendedBooks = snapshot.docs
        .map((doc) => BookModel.fromJson(doc.data()))
        .toList();
  }
}
