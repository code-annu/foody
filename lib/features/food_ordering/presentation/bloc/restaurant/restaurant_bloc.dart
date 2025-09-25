import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:foody/features/food_ordering/data/repository_impl/restaurant_repository.dart';
import 'package:foody/features/food_ordering/domain/model/restaurant.dart';
import 'package:foody/features/food_ordering/domain/usecase/find_restaurants_near_by_me.dart';
import 'package:meta/meta.dart';

part 'restaurant_event.dart';

part 'restaurant_state.dart';

class RestaurantBloc extends Bloc<RestaurantEvent, RestaurantState> {
  final findRestaurantsNearByMe = FindRestaurantsNearByMe(
    RestaurantRepository(),
  );

  RestaurantBloc() : super(RestaurantInitial()) {
    on<FetchNearByRestaurantsEvent>(_fetchNearByRestaurants);
  }

  FutureOr<void> _fetchNearByRestaurants(
    FetchNearByRestaurantsEvent event,
    Emitter<RestaurantState> emit,
  ) async {
    try {
      emit(FetchingNearByRestaurantsState());
      final restaurants = await findRestaurantsNearByMe.call(event.myLocation);
      emit(FetchedNearByRestaurantsSuccessState(restaurants));
    } catch (e) {
      emit(FetchedNearByRestaurantsFailureState(e.toString()));
    }
  }
}
