import 'package:flutter/material.dart';
import 'package:foody/features/food_ordering/domain/model/food_item.dart';

class FoodItemWidget extends StatelessWidget {
  final FoodItem foodItem;

  const FoodItemWidget({super.key, required this.foodItem});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [_buildFoodName(context), Spacer(), _buildFoodPrice(context)],
    );
  }

  Widget _buildFoodName(BuildContext context) {
    return Text(foodItem.name, style: Theme.of(context).textTheme.titleSmall);
  }

  Widget _buildFoodPrice(BuildContext context) {
    return Text(
      "Rs. ${foodItem.price}",
      style: Theme.of(context).textTheme.bodyMedium!.copyWith(
        color: Theme.of(context).colorScheme.primaryContainer,
      ),
    );
  }
}
