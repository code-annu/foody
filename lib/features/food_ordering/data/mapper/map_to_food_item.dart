import 'package:foody/features/food_ordering/domain/model/food_item.dart';
import 'package:foody/localdata/item.dart';

FoodItem mapToFoodItem(Item item) {
  return FoodItem(id: item.id, name: item.name, price: item.price);
}
