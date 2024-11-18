class FoodDetailModel {
  final String name;
  final String? quantity; // Quantity is optional

  FoodDetailModel({
    required this.name,
    this.quantity,
  });
}