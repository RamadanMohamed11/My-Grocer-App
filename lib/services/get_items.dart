import 'dart:developer';

import 'package:shop_app/data/categories.dart';
import 'package:shop_app/helper/api.dart';
import 'package:shop_app/models/category_model.dart';
import 'package:shop_app/models/grocery_item_model.dart';

class GetItems {
  Future<List<GroceryItemModel>> getItems() async {
    try {
      List<GroceryItemModel> items = [];
      final dynamic data = await API().get(
        url:
            "https://shop-app-4bec7-default-rtdb.firebaseio.com/shopping_list.json",
      );
      if (data != null) {
        data.forEach((key, value) {
          late CategoryModel categoryModel;
          for (final category in Categories.values) {
            if (value['category'] == category.name) {
              categoryModel = CategoryModel(
                value['category'],
                categories[category]!.color,
              );
            }
          }
          items.add(
            GroceryItemModel(
              id: key,
              name: value['name'],
              quantity: value['quantity'],
              category: categoryModel,
            ),
          );
        });
      }
      log(items.toString());
      return items;
    } catch (error) {
      throw Exception("There is an error in fetching data");
    }
  }
}
