import 'package:foody/features/food_ordering/domain/model/restaurant.dart';
import 'package:foody/localdata/restaurant.dart' as local;

Restaurant mapToRestaurant(local.Restaurant localRestaurant) {
  return Restaurant(
    id: localRestaurant.id,
    name: localRestaurant.name,
    distance: localRestaurant.distance,
    address: localRestaurant.address,
    items: localRestaurant.items,
  );
}
