import 'package:shop_app/models/grocery_item_model.dart';

abstract class ItemsCubitStates {}

class ItemsCubitInitial extends ItemsCubitStates {}

class ItemsCubitLoading extends ItemsCubitStates {}

class ItemsCubitSuccess extends ItemsCubitStates {
  final List<GroceryItemModel> items;
  ItemsCubitSuccess({required this.items});
}

class ItemsCubitError extends ItemsCubitStates {
  final String errorMessage;
  ItemsCubitError({required this.errorMessage});
}
