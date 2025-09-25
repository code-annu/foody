part of 'restaurant_bloc.dart';

@immutable
sealed class RestaurantEvent {}

final class FetchNearByRestaurantsEvent extends RestaurantEvent {
  final int myLocation;

  FetchNearByRestaurantsEvent(this.myLocation);
}
