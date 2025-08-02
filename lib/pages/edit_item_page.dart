import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/cubits/items_cubit/items_cubit.dart';
import 'package:shop_app/data/categories.dart';
import 'package:shop_app/helper/extension.dart';
import 'package:shop_app/models/category_model.dart';
import 'package:shop_app/models/grocery_item_model.dart';
import 'package:shop_app/widgets/custom_text_form_field.dart';

class EditItemPage extends StatefulWidget {
  const EditItemPage({super.key, required this.groceryItemModel});

  @override
  State<EditItemPage> createState() => _EditItemPageState();
  final GroceryItemModel groceryItemModel;
}

class _EditItemPageState extends State<EditItemPage> {
  late Categories currentCategory = Categories.values.firstWhere(
    (category) => category.name == widget.groceryItemModel.category.name,
  );

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late String itemName;
  late String quantity;

  void nameOnSave(String? value) {
    itemName = value!;
    print(itemName);
  }

  void quantityOnSave(String? value) {
    quantity = value!;
    print(quantity);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        foregroundColor: Colors.white,
        backgroundColor: Colors.teal,
        title: const Text(
          'Edit Grocery Item',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              CustomTextFormField(
                textFormType: "Item Name",
                onSaved: nameOnSave,
                initialValue: widget.groceryItemModel.name,
              ),
              SizedBox(height: 25),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,

                children: [
                  Expanded(
                    child: CustomTextFormField(
                      textFormType: "Quantity",
                      onSaved: quantityOnSave,
                      initialValue: widget.groceryItemModel.quantity,
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: DropdownButtonFormField(
                      value: currentCategory,
                      items: [
                        for (final category in categories.keys)
                          DropdownMenuItem(
                            value: category,
                            child: Row(
                              children: [
                                Container(
                                  width: 20,
                                  height: 20,
                                  color: categories[category]!.color,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  categories[category]!.name,
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                      onChanged: (value) {
                        if (value == null) {
                          return;
                        }
                        currentCategory = value;
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 100),
              Column(
                children: [
                  IntrinsicHeight(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              fixedSize: const Size(100, 50),
                              backgroundColor: Colors.teal,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                _formKey.currentState!.save();
                                await BlocProvider.of<ItemsCubit>(
                                  context,
                                ).editItem(
                                  id: widget.groceryItemModel.id,
                                  name: itemName,
                                  quantity: quantity,
                                  category: currentCategory.name,
                                );
                                if (!mounted) return;
                                context.pop();
                              }
                            },
                            child: const Text(
                              'Edit',
                              style: TextStyle(
                                fontSize: 20,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              _formKey.currentState!.reset();
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.teal,
                                  width: 3,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Center(
                                child: Text(
                                  'Reset',
                                  style: TextStyle(
                                    fontSize: 20,
                                    color: Colors.teal,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),
                  InkWell(
                    onTap: () => context.pop(),
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.red, width: 3),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.red,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
