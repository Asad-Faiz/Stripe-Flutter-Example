import 'dart:convert';

import 'package:http/http.dart' as http;

class PaymentService {
  createPaymentIntent(String amount) async {
    try {
      Map<String, dynamic> body = {
        'amount': ((int.parse(amount)) * 100).toString(),
        'currency': 'usd',
        'payment_method_types[]': 'card',
      };
      var secretKey = 'your secret Key';
      var response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        body: body,
        headers: {
          'Authorization': 'Bearer $secretKey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body.toString());
      } else {
        throw Exception('Failed to create payment intent');
      }
    } catch (e) {}
  }
}
