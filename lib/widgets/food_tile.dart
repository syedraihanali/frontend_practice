import 'package:flutter/material.dart';
import 'package:frontend_practice/constants/button.dart';
import 'package:frontend_practice/models/food_model.dart';

class FoodTile extends StatelessWidget {
  final FoodModel food;
  const FoodTile({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.none,
      color: Colors.white,
      elevation: 0,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          food.name,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          food.description,
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                        SizedBox(height: 8),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "\$",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey[600],
                              ),
                            ),
                            Text(
                              "${food.price}",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            SizedBox(width: 12),
                            Icon(Icons.star, size: 18, color: Colors.green[700]),
                            SizedBox(width: 4),
                            Text(
                              "${food.rating}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.green[700],
                              ),
                            ),
                            SizedBox(width: 4),
                            Text(
                              "(${food.totalReviews})", 
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(
                      Radius.circular(12),
                    ),
                    child: Image.asset(
                      food.imageUrl,
                      height: 110,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),

            
            Positioned(
              bottom: -10,
              right: 16,
              child: CustomButton(
                text: "ADD",
                backgroundColor: Colors.red[900]!,
                textColor: Colors.white,
                width: 120,
                onTap: () {
                },
              ),
            ),
            
          ],
        ),
      ),
    );
  }
}
