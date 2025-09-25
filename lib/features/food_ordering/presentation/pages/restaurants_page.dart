import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foody/features/food_ordering/domain/model/restaurant.dart';
import 'package:foody/features/food_ordering/presentation/bloc/restaurant/restaurant_bloc.dart';
import 'package:foody/features/food_ordering/presentation/widgets/restaurant_widget.dart';

class RestaurantsPage extends StatefulWidget {
  final ValueChanged<Restaurant> onRestaurantClick;

  const RestaurantsPage({super.key, required this.onRestaurantClick});

  @override
  State<RestaurantsPage> createState() => _RestaurantsPageState();
}

class _RestaurantsPageState extends State<RestaurantsPage> {
  @override
  void initState() {
    super.initState();
    context.read<RestaurantBloc>().add(FetchNearByRestaurantsEvent(10));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppBar(), body: _buildBody());
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text("Near by Restaurants"),
      centerTitle: true,
      surfaceTintColor: Theme.of(context).colorScheme.surface,
      backgroundColor: Theme.of(context).colorScheme.surface,
    );
  }

  Widget _buildBody() {
    return BlocBuilder<RestaurantBloc, RestaurantState>(
      builder: (context, state) {
        if (state is FetchedNearByRestaurantsSuccessState) {
          return ListView.builder(
            itemCount: state.restaurants.length,
            itemBuilder: (context, index) {
              return RestaurantWidget(
                restaurant: state.restaurants[index],
                onClick: widget.onRestaurantClick,
              );
            },
          );
        }
        if (state is FetchedNearByRestaurantsFailureState) {
          return _buildErrorWidget(state.message);
        }
        return _buildLoadingWidget();
      },
    );
  }

  Widget _buildLoadingWidget() {
    return Center(
      child: CircularProgressIndicator(
        color: Theme.of(context).colorScheme.primaryContainer,
      ),
    );
  }

  Widget _buildErrorWidget(String error) {
    return Text(
      error,
      style: Theme.of(context).textTheme.titleLarge!.copyWith(
        color: Theme.of(context).colorScheme.error,
      ),
    );
  }
}
