import 'package:freezed_annotation/freezed_annotation.dart';

part 'restaurant.freezed.dart';

part 'restaurant.g.dart';

@freezed
sealed class Restaurant with _$Restaurant {
  const factory Restaurant({
    required id,
    required name,
    required distance,
    required address,
    required items,
  }) = _Restaurant;

  factory Restaurant.fromJson(Map<String, dynamic> json) => _$RestaurantFromJson(json);
}
