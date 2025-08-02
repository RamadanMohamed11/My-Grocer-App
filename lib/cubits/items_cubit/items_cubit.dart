import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/cubits/items_cubit/items_cubit_states.dart';
import 'package:shop_app/data/categories.dart';
import 'package:shop_app/models/category_model.dart';
import 'package:shop_app/models/grocery_item_model.dart';
import 'package:shop_app/services/add_new_item.dart';
import 'package:shop_app/services/delete_item.dart';
import 'package:shop_app/services/edit_item.dart';
import 'package:shop_app/services/get_items.dart';

class ItemsCubit extends Cubit<ItemsCubitStates> {
  ItemsCubit() : super(ItemsCubitInitial());
  late List<GroceryItemModel> items;

  Future<void> getItems() async {
    items = [];
    emit(ItemsCubitLoading());

    try {
      items = await GetItems().getItems();

      emit(ItemsCubitSuccess(items: items));
    } catch (error) {
      emit(ItemsCubitError(errorMessage: error.toString()));
    }
  }

  Future<void> addItem({
    required String name,
    required String quantity,
    required String category,
  }) async {
    emit(ItemsCubitLoading());
    try {
      final Map<String, dynamic> id = await AddNewItem().addNewItem(
        name,
        quantity,
        category,
      );
      late CategoryModel categoryModel;
      for (final currentCategory in Categories.values) {
        if (category == currentCategory.name) {
          categoryModel = CategoryModel(
            category,
            categories[currentCategory]!.color,
          );
        }
      }
      items.add(
        GroceryItemModel(
          name: name,
          quantity: quantity,
          category: categoryModel,
          id: id['name'].toString(),
        ),
      );
      emit(ItemsCubitSuccess(items: items));
    } catch (error) {
      emit(ItemsCubitError(errorMessage: error.toString()));
    }
  }

  void deleteItem(String id) {
    emit(ItemsCubitLoading());
    DeleteItem()
        .deleteItem(id)
        .then((data) {
          items.removeWhere((item) => item.id == id);
          emit(ItemsCubitSuccess(items: items));
        })
        .catchError((error) {
          log(error);
          emit(ItemsCubitError(errorMessage: error.toString()));
        });
  }

  Future<void> editItem({
    required String name,
    required String quantity,
    required String category,
    required String id,
  }) async {
    emit(ItemsCubitLoading());
    try {
      await EditItem().editItem(
        name: name,
        quantity: quantity,
        category: category,
        id: id,
      );
      // await getItems();

      late CategoryModel categoryModel;
      for (final currentCategory in Categories.values) {
        if (category == currentCategory.name) {
          categoryModel = CategoryModel(
            category,
            categories[currentCategory]!.color,
          );
        }
      }
      items.removeWhere((item) => item.id == id);
      items.add(
        GroceryItemModel(
          name: name,
          quantity: quantity,
          category: categoryModel,
          id: id,
        ),
      );
      emit(ItemsCubitSuccess(items: items));
    } catch (error) {
      emit(ItemsCubitError(errorMessage: error.toString()));
    }
  }
}
