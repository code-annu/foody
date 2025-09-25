import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:foody/features/food_ordering/data/repository_impl/restaurant_repository.dart';
import 'package:foody/features/food_ordering/domain/model/restaurant.dart';
import 'package:foody/features/food_ordering/domain/usecase/get_restaurant_details.dart';
import 'package:meta/meta.dart';

part 'restaurant_detail_event.dart';

part 'restaurant_detail_state.dart';

class RestaurantDetailBloc
    extends Bloc<RestaurantDetailEvent, RestaurantDetailState> {
  final GetRestaurantDetails _getRestaurantDetails = GetRestaurantDetails(
    RestaurantRepository(),
  );

  RestaurantDetailBloc() : super(RestaurantDetailInitial()) {
    on<FetchRestaurantDetailsEvent>(_fetchRestaurantDetail);
  }

  FutureOr<void> _fetchRestaurantDetail(
    FetchRestaurantDetailsEvent event,
    Emitter<RestaurantDetailState> emit,
  ) async {
    try {
      emit(FetchingRestaurantDetailState());
      final restaurantDetail = await _getRestaurantDetails.call(event.id);
      emit(FetchedRestaurantDetailSuccessState(restaurantDetail));
    } catch (e) {
      emit(FetchedRestaurantDetailFailureState(e.toString()));
    }
  }
}
