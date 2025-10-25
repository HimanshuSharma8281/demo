class FoodItem {
  final String name;
  final int calories;

  FoodItem({required this.name, required this.calories});

  // fromJson
  factory FoodItem.fromJson(Map<String, dynamic> json) {
    return FoodItem(
      name: json['name'],
      calories: json['calories'],
    );
  }

  // toJson
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'calories': calories,
    };
  }
}
