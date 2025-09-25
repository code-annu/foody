part of 'restaurant_bloc.dart';

@immutable
sealed class RestaurantState {}

@immutable
sealed class FoodOrderingActionState extends RestaurantState {}

final class RestaurantInitial extends RestaurantState {}

final class FoodOrderingInitial extends RestaurantState {}

final class FetchingNearByRestaurantsState extends RestaurantState {}

final class FetchedNearByRestaurantsSuccessState extends RestaurantState {
  final List<Restaurant> restaurants;

  FetchedNearByRestaurantsSuccessState(this.restaurants);
}

final class FetchedNearByRestaurantsFailureState extends RestaurantState {
  final String message;

  FetchedNearByRestaurantsFailureState(this.message);
}
