import 'package:foody/features/food_ordering/data/mapper/map_to_food_item.dart';
import 'package:foody/features/food_ordering/data/mapper/map_to_restaurant.dart';
import 'package:foody/features/food_ordering/domain/model/food_item.dart';
import 'package:foody/features/food_ordering/domain/model/restaurant.dart';
import 'package:foody/features/food_ordering/domain/repository/irestaurant_repository.dart';
import 'package:foody/localdata/local_data.dart';

class RestaurantRepository extends IRestaurantRepository {
  @override
  Future<List<FoodItem>> getFoodItems(int id) {
    var restaurants = LocalData.restaurants
        .where((element) => element.id == id)
        .toList();
    var restaurant = restaurants.firstWhere((element) => element.id == id);
    var items = restaurant.items;
    var foodItems = items.map((item) => mapToFoodItem(item));
    return Future.value(foodItems.toList());
  }

  @override
  Future<List<Restaurant>> getRestaurantInRange(int range) {
    var dataList = LocalData.restaurants
        .where((data) => (data.distance - range).abs() <= 5)
        .toList();
    var restaurants = dataList.map((data) => mapToRestaurant(data));
    return Future.value(restaurants.toList());
  }

  @override
  Future<Restaurant> getRestaurant(int id) {
    var data = LocalData.restaurants.firstWhere((element) => element.id == id);
    var restaurant = mapToRestaurant(data);
    return Future.value(restaurant);
  }
}
