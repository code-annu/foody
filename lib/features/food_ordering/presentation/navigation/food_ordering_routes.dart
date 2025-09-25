import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foody/features/food_ordering/presentation/bloc/restaurant/restaurant_bloc.dart';
import 'package:foody/features/food_ordering/presentation/bloc/restaurant_detail/restaurant_detail_bloc.dart';
import 'package:foody/features/food_ordering/presentation/pages/restaurant_detail_page.dart';
import 'package:foody/features/food_ordering/presentation/pages/restaurants_page.dart';
import 'package:go_router/go_router.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
var foodOrderingRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: "/",
  routes: [
    GoRoute(
      path: "/",
      name: 'restaurant',
      builder: (context, state) {
        return BlocProvider(
          create: (context) => RestaurantBloc(),
          child: RestaurantsPage(
            onRestaurantClick: (s) {
              context.go("/restaurant/${s.id}");
            },
          ),
        );
      },
      routes: [
        GoRoute(
          path: "/restaurant/:restId",
          builder: (context, state) {
            final restId = state.pathParameters['restId']!;
            return BlocProvider(
              create: (context) => RestaurantDetailBloc(),
              child: RestaurantDetailPage(restId: int.parse(restId)),
            );
          },
        ),
      ],
    ),
  ],
);
