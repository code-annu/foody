import 'package:foody/features/food_ordering/domain/model/restaurant.dart';
import 'package:foody/features/food_ordering/domain/repository/irestaurant_repository.dart';

class FindRestaurantsNearByMe {
  final IRestaurantRepository restaurantRepository;

  FindRestaurantsNearByMe(this.restaurantRepository);

  Future<List<Restaurant>> call(int myLocation) {
    return restaurantRepository.getRestaurantInRange(myLocation);
  }
}
