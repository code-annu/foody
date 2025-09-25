import 'package:foody/localdata/item.dart';

class Restaurant {
  int id;
  String name;
  int distance;
  String address;
  List<Item> items;

  Restaurant({
    required this.id,
    required this.name,
    required this.distance,
    required this.address,
    required this.items,
  });
}
