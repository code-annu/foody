import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foody/core/widgets/loading_widget.dart';
import 'package:foody/features/food_ordering/domain/model/food_item.dart';
import 'package:foody/features/food_ordering/domain/model/restaurant.dart';
import 'package:foody/features/food_ordering/presentation/bloc/restaurant_detail/restaurant_detail_bloc.dart';
import 'package:foody/features/food_ordering/presentation/widgets/food_item_widget.dart';

class RestaurantDetailPage extends StatefulWidget {
  final int restId;

  const RestaurantDetailPage({super.key, required this.restId});

  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<RestaurantDetailBloc>().add(
      FetchRestaurantDetailsEvent(widget.restId),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppBar(), body: _buildBody());
  }

  PreferredSizeWidget _buildAppBar() {
    var title = "";
    var state = context.watch<RestaurantDetailBloc>().state;
    if (state is FetchedRestaurantDetailSuccessState) {
      title = state.restaurant.name;
    }
    return AppBar(
      title: Text(title),
      centerTitle: true,
      surfaceTintColor: Theme.of(context).colorScheme.surface,
      backgroundColor: Theme.of(context).colorScheme.surface,
    );
  }

  Widget _buildBody() {
    return BlocBuilder<RestaurantDetailBloc, RestaurantDetailState>(
      builder: (context, state) {
        if (state is FetchedRestaurantDetailSuccessState) {
          return _buildTopSection(state.restaurant);
        }
        if (state is FetchedRestaurantDetailFailureState) {
          return ErrorWidget(state.message);
        }
        return LoadingWidget();
      },
    );
  }

  Widget _buildTopSection(Restaurant restaurant) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15,vertical: 10),
      child: Column(
        children: [
          Row(
            children: [
              Text(restaurant.address, style: theme.textTheme.bodyLarge),
              Spacer(),
              Text(
                "${restaurant.distance} Km",
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
          SizedBox(height: 30.0),
          _buildFoodItemsList(restaurant),
        ],
      ),
    );
  }

  Widget _buildFoodItemsList(Restaurant restaurant) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (context, index) =>
            FoodItemWidget(foodItem: restaurant.items[index]),
        separatorBuilder: (context, index) => SizedBox(height: 20.0),
        itemCount: restaurant.items.length,
      ),
    );
  }
}
