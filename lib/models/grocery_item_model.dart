import 'package:shop_app/models/category_model.dart';

class GroceryItemModel {
  final String id;
  final String name;
  final String quantity;
  final CategoryModel category;

  const GroceryItemModel({
    required this.id,
    required this.name,
    required this.quantity,
    required this.category,
  });

  // factory GroceryItemModel.fromJson(Map<String, dynamic> json) {
  //   return GroceryItemModel(
  //     id: json['id'],
  //     name: json['name'],
  //     quantity: json['quantity'],
  //     category: CategoryModel.fromJson(json['category']),
  //   );
  // }
}
