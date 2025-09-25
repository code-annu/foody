import 'package:flutter/material.dart';

class RestaurantDetailPage extends StatefulWidget {
  final String restId;

  const RestaurantDetailPage({super.key, required this.restId});

  @override
  State<RestaurantDetailPage> createState() => _RestaurantDetailPageState();
}

class _RestaurantDetailPageState extends State<RestaurantDetailPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("Your details")));
  }
}
