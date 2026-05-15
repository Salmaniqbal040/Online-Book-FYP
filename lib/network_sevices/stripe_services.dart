import 'dart:convert';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:http/http.dart' as http;

class StripeService {
  static const String secretKey = "sk_test_51SztKXFxbrjuQKEhZnP380xDbGYwLgin3j1Yo6896Hi9OEG6gwBZ4G6m6Wbpkb3L3sWK1eB0a4xjH0KZFbu8hm8100iaP5xios";

  static Future<String?> chargeAmount(double amount) async {
    try {
      int amountInCents = (amount * 100).toInt();

      // :one: Create PaymentIntent directly from Stripe API
      final response = await http.post(
        Uri.parse("https://api.stripe.com/v1/payment_intents"),
        headers: {
          "Authorization": "Bearer $secretKey",
          "Content-Type": "application/x-www-form-urlencoded",
        },
        body: {
          "amount": amountInCents.toString(),
          "currency": "pkr",
          "automatic_payment_methods[enabled]": "true",
        },
      );

      final jsonResponse = jsonDecode(response.body);

      if (response.statusCode != 200) {
        throw Exception(jsonResponse["error"]["message"]);
      }

      String clientSecret = jsonResponse["client_secret"];


      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: clientSecret,
          merchantDisplayName: "Your App Name",
        ),
      );


      await Stripe.instance.presentPaymentSheet();
      print("Payment Successful :white_check_mark:");
      return clientSecret;

    } on StripeException catch (e) {
      print("Stripe Error: ${e.error.localizedMessage}");
    } catch (e) {
      print("Error: $e");
    }
    return null;
  }
}