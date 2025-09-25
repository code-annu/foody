import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:foody/app/theme/theme.dart';
import 'package:foody/app/theme/util.dart';
import 'package:foody/features/food_ordering/presentation/bloc/restaurant/restaurant_bloc.dart';
import 'package:foody/features/food_ordering/presentation/navigation/food_ordering_routes.dart';
import 'package:foody/features/food_ordering/presentation/pages/restaurants_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final brightness = View.of(context).platformDispatcher.platformBrightness;

    // Retrieves the default theme for the platform
    //TextTheme textTheme = Theme.of(context).textTheme;

    // Use with Google Fonts package to use downloadable fonts
    TextTheme textTheme = createTextTheme(context, "Inter", "Inter");

    MaterialTheme theme = MaterialTheme(textTheme);
    return MaterialApp.router(
      title: 'Flutter Demo',
      theme: brightness == Brightness.light ? theme.light() : theme.dark(),
      debugShowCheckedModeBanner: false,
      routerConfig: foodOrderingRouter,
      // home: BlocProvider(
      //   create: (context) => RestaurantBloc(),
      //   child: RestaurantsPage(onRestaurantClick: (restaurant) {}),
      // ),
    );
  }
}
