import 'package:flutter_test/flutter_test.dart';
import 'package:balera_customer_app/core/utils/partner_product_rotation_util.dart';
import 'package:balera_customer_app/models/food_item_model.dart';
import 'package:balera_customer_app/models/restaurant_model.dart';

/// Client requirement: every time the customer opens the app they see a fresh mix of dishes
/// from different hotels, but the order must not jump around while they are using the app.
void main() {
  final restaurants = List.generate(
    6,
    (i) => RestaurantModel(id: 'H$i', name: 'Hotel $i', address: 'Bale Robe', status: 'Active', isPartner: true),
  );
  final foods = [
    for (var h = 0; h < 6; h++)
      for (var d = 0; d < 5; d++)
        FoodItemModel(id: 'H$h-D$d', restaurantId: 'H$h', name: 'Dish $d of hotel $h', price: 100.0 + d),
  ];

  List<String> order(int seed) => PartnerProductRotationUtil.rotateProducts(
        foods: foods,
        restaurants: restaurants,
        sessionSeed: seed,
      ).map((f) => f.id).toList();

  test('same app session (same seed) always gives the same order: no jumping while scrolling', () {
    expect(order(42), order(42));
  });

  test('different app launches (different seeds) give a different mix of hotels and dishes', () {
    final launches = {for (final seed in [1, 2, 3, 4, 5, 6, 7, 8]) order(seed).join(',')};
    expect(launches.length, greaterThan(5), reason: 'most launches should produce a different feed');

    final firstHotels = {for (final seed in [1, 2, 3, 4, 5, 6, 7, 8]) order(seed).first.split('-').first};
    expect(firstHotels.length, greaterThan(2), reason: 'the first hotel shown should vary between launches');
  });

  test('still fair: every dish appears exactly once and hotels are interleaved', () {
    for (final seed in [11, 22, 33]) {
      final ids = order(seed);
      expect(ids.length, foods.length);
      expect(ids.toSet().length, foods.length);

      // With 6 hotels x 5 dishes, no two neighbouring dishes come from the same hotel.
      for (var i = 1; i < ids.length; i++) {
        expect(ids[i].split('-').first, isNot(ids[i - 1].split('-').first),
            reason: 'seed $seed: dishes $i-1 and $i come from the same hotel');
      }

      // The first row of 6 shows one dish from every hotel.
      expect(ids.take(6).map((id) => id.split('-').first).toSet().length, 6);
    }
  });
}
