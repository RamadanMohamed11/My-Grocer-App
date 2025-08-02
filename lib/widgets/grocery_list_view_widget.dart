import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:shop_app/models/grocery_item_model.dart';
import 'package:shop_app/widgets/grocery_item_widget.dart';

class GroceryListViewWidget extends StatelessWidget {
  const GroceryListViewWidget({super.key, required this.groceryItems});
  final List<GroceryItemModel> groceryItems;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: groceryItems.length,
      itemBuilder: (BuildContext context, int index) {
        return AnimationConfiguration.staggeredList(
          position: index,
          duration: const Duration(milliseconds: 100),
          child: SlideAnimation(
            duration: const Duration(milliseconds: 1500),
            curve: Curves.fastLinearToSlowEaseIn,
            horizontalOffset: -300,
            verticalOffset: -850,
            child: GroceryItemWidget(groceryItem: groceryItems[index]),
          ),
        );
      },
    );
  }
}
