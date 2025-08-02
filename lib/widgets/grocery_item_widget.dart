import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/cubits/items_cubit/items_cubit.dart';
import 'package:shop_app/helper/extension.dart';
import 'package:shop_app/helper/tansitions.dart';
import 'package:shop_app/models/grocery_item_model.dart';
import 'package:shop_app/pages/edit_item_page.dart';

class GroceryItemWidget extends StatelessWidget {
  const GroceryItemWidget({super.key, required this.groceryItem});
  final GroceryItemModel groceryItem;

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: ValueKey(groceryItem.id),
      onDismissed: (_) {
        BlocProvider.of<ItemsCubit>(context).deleteItem(groceryItem.id);
      },
      background: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
          color: Colors.red,
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            const Icon(Icons.delete, color: Colors.white, size: 30.0),
            const SizedBox(width: 10.0),
            Text(
              'Delete',
              style: TextStyle(color: Colors.white, fontSize: 20.0),
            ),
          ],
        ),
      ),
      secondaryBackground: Container(
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
          color: Colors.red,
        ),
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              'Delete',
              style: TextStyle(color: Colors.white, fontSize: 20.0),
            ),
            const SizedBox(width: 10.0),

            const Icon(Icons.edit, color: Colors.white, size: 30.0),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(5.0),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(8.0)),
            color: Colors.grey[850],
          ),
          child: ListTile(
            trailing: IconButton(
              onPressed: () {
                context.push(
                  CustomSizeTransition(
                    EditItemPage(groceryItemModel: groceryItem),
                    alignment: Alignment.centerRight,
                  ),
                );
              },
              icon: Icon(Icons.edit, size: 30),
            ),
            title: Text(
              groceryItem.name,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              'Quantity: ${groceryItem.quantity}',
              style: TextStyle(fontSize: 16),
            ),
            leading: Icon(
              Icons.category,
              size: 35,
              color: groceryItem.category.color,
            ),
          ),
        ),
      ),
    );
  }
}
