import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:payment_gateways/stripepaymentscreen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment file
  await dotenv.load(fileName: "assets/.env");

  // Set the publishable key (from .env)
  Stripe.publishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY']!;
  await Stripe.instance.applySettings();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Stripe Payment',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StripePaymentScreen(),
    );
  }
}
