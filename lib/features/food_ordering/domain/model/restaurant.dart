import 'package:freezed_annotation/freezed_annotation.dart';

import 'food_item.dart';

part 'restaurant.g.dart';

@JsonSerializable()
class Restaurant {
  final int id;
  final String name;
  final int distance;
  final String address;
  final List<FoodItem> items;

  Restaurant({
    required this.id,
    required this.name,
    required this.distance,
    required this.address,
    required this.items,
  });

  factory Restaurant.fromJson(Map<String, dynamic> json) =>
      _$RestaurantFromJson(json);

  Map<String, dynamic> toJson() => _$RestaurantToJson(this);
}
