import 'package:flutter/material.dart';
import 'package:frontend_practice/data/foods.dart';
import 'package:frontend_practice/widgets/food_tile.dart'; 

class AllDishesList extends StatelessWidget {
  const AllDishesList({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: foods.length,
      itemBuilder: (context, index) {
        final food = foods[index];
        return FoodTile(food: food);
      },
    );
  }
}