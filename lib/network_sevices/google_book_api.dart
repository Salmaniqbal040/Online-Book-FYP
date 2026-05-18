import 'dart:convert';
import 'package:http/http.dart' as http;

class GoogleBookService {
  static Future<Map<String, dynamic>?> fetchBook(String isbn) async {
    final url =
        "https://www.googleapis.com/books/v1/volumes?q=isbn:$isbn";

    final res = await http.get(Uri.parse(url));

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);

      if (data["items"] == null) return null;

      final book = data["items"][0]["volumeInfo"];

      return {
        "title": book["title"] ?? "",
        "author": (book["authors"] != null)
            ? book["authors"][0]
            : "Unknown",
        "description": book["description"] ?? "",
        "image": book["imageLinks"]?["thumbnail"] ?? "",
        "isbn": isbn,
      };
    }

    return null;
  }
}