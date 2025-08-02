import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:shop_app/cubits/items_cubit/items_cubit.dart';
import 'package:shop_app/cubits/items_cubit/items_cubit_states.dart';
import 'package:shop_app/helper/extension.dart';
import 'package:shop_app/helper/tansitions.dart';
import 'package:shop_app/pages/new_item_page.dart';
import 'package:shop_app/widgets/grocery_list_view_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    BlocProvider.of<ItemsCubit>(context).getItems();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: Text(
          'Grocery List',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<ItemsCubit, ItemsCubitStates>(
        builder: (context, state) {
          if (state is ItemsCubitSuccess) {
            if (state.items.isNotEmpty) {
              return Padding(
                padding: const EdgeInsets.all(8.0),
                child: AnimationLimiter(
                  child: GroceryListViewWidget(groceryItems: state.items),
                ),
              );
            } else {
              return Center(
                child: Text(
                  'No Items Added yet',
                  style: TextStyle(
                    fontSize: 25,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            }
          } else if (state is ItemsCubitError) {
            return Center(
              child: Text(
                state.errorMessage.replaceFirst('Exception: ', ''),
                style: TextStyle(fontSize: 25, color: Colors.white),
              ),
            );
          }
          return Center(child: CircularProgressIndicator());
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push(
            CustomScaleTransition(
              NewItemPage(),
              alignment: Alignment.bottomRight,
            ),
          );
        },
        tooltip: 'Add Grocery Item',
        child: Icon(Icons.add, size: 35),
      ),
    );
  }
}
