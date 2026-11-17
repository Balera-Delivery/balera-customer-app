import 'package:flutter_test/flutter_test.dart';
import 'package:balera_customer_app/models/checkout_quote.dart';

void main() {
  group('CheckoutQuote', () {
    test('parses a multi-restaurant food quote from the backend', () {
      // Shape returned by POST /api/v1/customer/quote (captured from the real backend)
      final quote = CheckoutQuote.fromJson({
        'type': 'FOOD',
        'restaurants': [
          {
            'restaurantId': 'r1',
            'name': 'Shiroo Madii',
            'subtotal': 2000,
            'items': [
              {'foodItemId': 'f1', 'name': 'Special Fetira', 'price': 1000, 'quantity': 2, 'subtotal': 2000},
            ],
          },
          {
            'restaurantId': 'r2',
            'name': 'Filebebar Restaurant',
            'subtotal': 720,
            'items': [
              {'foodItemId': 'f2', 'name': 'Tibs', 'price': 720, 'quantity': 1, 'subtotal': 720},
            ],
          },
        ],
        'subtotal': 2720,
        'baseDeliveryFee': 65,
        'extraStops': 1,
        'extraStopFee': 30,
        'deliveryFee': 95,
        'discount': 0,
        'promoCode': null,
        'promotionId': null,
        'promoMessage': null,
        'total': 2815,
      });

      expect(quote.isFood, isTrue);
      expect(quote.restaurants.length, 2);
      expect(quote.restaurants.first.items.first.quantity, 2);
      expect(quote.deliveryFee, 95.0);
      expect(quote.extraStops, 1);
      expect(quote.total, 2815.0);
      expect(quote.promoRejected, isFalse);
    });

    test('detects a rejected promo code', () {
      final quote = CheckoutQuote.fromJson({
        'type': 'PACKAGE',
        'restaurants': [],
        'subtotal': 0,
        'deliveryFee': 120,
        'discount': 0,
        'promoCode': null,
        'promoMessage': 'Invalid promo code. Please check and try again.',
        'total': 120,
      });

      expect(quote.isFood, isFalse);
      expect(quote.total, 120.0);
      expect(quote.promoRejected, isTrue);
    });

    test('cart lines only send dish ID and quantity (never prices)', () {
      const line = CartLineRequest(foodItemId: 'f1', quantity: 3);
      expect(line.toJson(), {'foodItemId': 'f1', 'quantity': 3});
    });
  });
}
