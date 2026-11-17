/// Server-calculated checkout price (POST /api/v1/customer/quote).
/// The app shows these numbers as-is; the backend saves exactly the same values.
class CheckoutQuote {
  final bool isFood;
  final List<QuoteRestaurant> restaurants;
  final double subtotal;
  final double baseDeliveryFee;
  final int extraStops;
  final double extraStopFee;
  final double deliveryFee;
  final double discount;
  final String? promoCode;
  final String? promoMessage;
  final double total;

  const CheckoutQuote({
    required this.isFood,
    required this.restaurants,
    required this.subtotal,
    required this.baseDeliveryFee,
    required this.extraStops,
    required this.extraStopFee,
    required this.deliveryFee,
    required this.discount,
    required this.promoCode,
    required this.promoMessage,
    required this.total,
  });

  /// True when a promo code was sent but rejected (message explains why).
  bool get promoRejected => promoCode == null && (promoMessage?.isNotEmpty ?? false);

  factory CheckoutQuote.fromJson(Map<String, dynamic> json) {
    double toDouble(dynamic v) => v is num ? v.toDouble() : double.tryParse('$v') ?? 0.0;
    return CheckoutQuote(
      isFood: json['type'] == 'FOOD',
      restaurants: (json['restaurants'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(QuoteRestaurant.fromJson)
          .toList(),
      subtotal: toDouble(json['subtotal']),
      baseDeliveryFee: toDouble(json['baseDeliveryFee']),
      extraStops: (json['extraStops'] as num?)?.toInt() ?? 0,
      extraStopFee: toDouble(json['extraStopFee']),
      deliveryFee: toDouble(json['deliveryFee']),
      discount: toDouble(json['discount']),
      promoCode: json['promoCode']?.toString(),
      promoMessage: json['promoMessage']?.toString(),
      total: toDouble(json['total']),
    );
  }
}

class QuoteRestaurant {
  final String restaurantId;
  final String name;
  final double subtotal;
  final List<QuoteLine> items;

  const QuoteRestaurant({
    required this.restaurantId,
    required this.name,
    required this.subtotal,
    required this.items,
  });

  factory QuoteRestaurant.fromJson(Map<String, dynamic> json) {
    return QuoteRestaurant(
      restaurantId: json['restaurantId']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
      items: (json['items'] as List? ?? [])
          .whereType<Map<String, dynamic>>()
          .map(QuoteLine.fromJson)
          .toList(),
    );
  }
}

class QuoteLine {
  final String foodItemId;
  final String name;
  final double price;
  final int quantity;
  final double subtotal;

  const QuoteLine({
    required this.foodItemId,
    required this.name,
    required this.price,
    required this.quantity,
    required this.subtotal,
  });

  factory QuoteLine.fromJson(Map<String, dynamic> json) {
    return QuoteLine(
      foodItemId: json['foodItemId']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      subtotal: (json['subtotal'] as num?)?.toDouble() ?? 0.0,
    );
  }
}

/// One cart line sent to the backend: only the dish ID and quantity.
/// Names and prices are never sent; the server reads them from the database.
class CartLineRequest {
  final String foodItemId;
  final int quantity;

  const CartLineRequest({required this.foodItemId, required this.quantity});

  Map<String, dynamic> toJson() => {'foodItemId': foodItemId, 'quantity': quantity};
}
