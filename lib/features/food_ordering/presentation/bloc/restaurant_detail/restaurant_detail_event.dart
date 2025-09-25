part of 'restaurant_detail_bloc.dart';

@immutable
sealed class RestaurantDetailEvent {}

final class FetchRestaurantDetailsEvent extends RestaurantDetailEvent {
  final int id;

  FetchRestaurantDetailsEvent(this.id);
}
