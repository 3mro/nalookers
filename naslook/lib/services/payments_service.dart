import 'package:flutter_stripe/flutter_stripe.dart';

class PaymentsService {
  PaymentsService();

  // TODO(naslook:payments): Initialize Stripe with publishable key and handle payment intents via Firebase Extensions
  Future<void> initStripe(String publishableKey) async {
    Stripe.publishableKey = publishableKey;
  }

  // TODO(naslook:payments): Implement 2.5% commission calculation client hints. Real enforcement must be via Cloud Functions.
  num calculateCommission(num amount) => (amount * 0.025);
}

