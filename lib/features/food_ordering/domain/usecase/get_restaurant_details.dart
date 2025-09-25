import 'package:foody/features/food_ordering/domain/model/restaurant.dart';
import 'package:foody/features/food_ordering/domain/repository/irestaurant_repository.dart';

class GetRestaurantDetails {
  final IRestaurantRepository restaurantRepository;

  GetRestaurantDetails(this.restaurantRepository);

  Future<Restaurant> call(int id) {
    return restaurantRepository.getRestaurant(id);
  }
}
