import 'package:flutter/material.dart';
import 'package:frontend_practice/data/foods.dart';
import 'package:frontend_practice/widgets/food_tile.dart'; 

class TodaysMenu extends StatelessWidget {
  const TodaysMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final todaysMenu = foods.where((food) => food.isToday == true).toList();
    return ListView.builder(
      itemCount: todaysMenu.length,
      itemBuilder: (context, index) {
        final food = todaysMenu[index];
        return FoodTile(food: food);
      },
    );
  }
}