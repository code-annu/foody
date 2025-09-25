import 'package:foody/features/food_ordering/domain/model/food_item.dart';
import 'package:foody/features/food_ordering/domain/model/restaurant.dart';

abstract class IRestaurantRepository {
  Future<List<Restaurant>> getRestaurantInRange(int range);

  Future<List<FoodItem>> getFoodItems(int id);

  Future<Restaurant> getRestaurant(int id);
}
