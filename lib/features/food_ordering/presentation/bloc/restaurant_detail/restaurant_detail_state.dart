part of 'restaurant_detail_bloc.dart';

@immutable
sealed class RestaurantDetailState {}

final class RestaurantDetailInitial extends RestaurantDetailState {}

final class FetchingRestaurantDetailState extends RestaurantDetailState {}

final class FetchedRestaurantDetailSuccessState extends RestaurantDetailState {
  final Restaurant restaurant;

  FetchedRestaurantDetailSuccessState(this.restaurant);
}

final class FetchedRestaurantDetailFailureState extends RestaurantDetailState {
  final String message;

  FetchedRestaurantDetailFailureState(this.message);
}
