import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class StripeService {
  static String secretKey = dotenv.env['STRIPE_SECRET_KEY']!;

  // Create Payment Intent
  static Future<Map<String, dynamic>> createPaymentIntent(
    String amount,
    String currency,
  ) async {
    try {
      var body = {
        'amount': (double.parse(amount) * 100).toInt().toString(),
        'currency': currency,
        'payment_method_types[]': 'card',
      };

      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer $secretKey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: body,
      );

      if (response.statusCode != 200 && response.statusCode != 201) {
        throw Exception('Failed to create PaymentIntent: ${response.body}');
      }

      return json.decode(response.body);
    } catch (err) {
      throw Exception(err.toString());
    }
  }
}
