class FoodModel {
  final String name;
  final String description;
  final double price;
  final double? rating;
  final int totalReviews;
  final String imageUrl;
  final bool? isToday;

  FoodModel({
    required this.imageUrl,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    this.isToday = false,
    required this.totalReviews,
  });
}