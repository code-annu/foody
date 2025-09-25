import 'package:flutter/material.dart';
import 'package:foody/features/food_ordering/domain/model/restaurant.dart';

class RestaurantWidget extends StatelessWidget {
  final Restaurant restaurant;
  final ValueChanged<Restaurant> onClick;

  const RestaurantWidget({
    super.key,
    required this.restaurant,
    required this.onClick,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey, width: 1),
      ),
      child: InkWell(
        onTap: () {
          onClick(restaurant);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRestaurantName(context: context, name: restaurant.name),
            _buildAddressWithDistance(
              context: context,
              address: restaurant.address,
              distance: restaurant.distance,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRestaurantName({
    required BuildContext context,
    required String name,
  }) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 10.0, top: 5),
      child: Text(name, style: theme.textTheme.titleMedium),
    );
  }

  Widget _buildAddressWithDistance({
    required BuildContext context,
    required String address,
    required int distance,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10),
      child: Row(
        children: [
          Text(address, style: Theme.of(context).textTheme.bodyMedium),
          const Spacer(),
          Text("$distance KM", style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
