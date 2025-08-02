import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.textFormType,
    this.onSaved,
    this.initialValue,
  });
  final String textFormType;
  final Function(String?)? onSaved;
  final String? initialValue;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      initialValue: initialValue,
      onSaved: onSaved,
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      validator: (value) {
        if (textFormType == "Item Name") {
          if (value == null ||
              value.isEmpty ||
              value.trim().isEmpty ||
              value.trim().length < 3 ||
              value.trim().length > 50) {
            return 'Please enter an item name';
          }
        } else if (textFormType == "Quantity") {
          if (value == null ||
              value.isEmpty ||
              value.trim().isEmpty ||
              int.tryParse(value) == null ||
              int.tryParse(value)! <= 0) {
            return 'Please enter a valid quantity';
          }
        }
        return null;
      },
      keyboardType: textFormType == "Item Name" ? null : TextInputType.number,
      maxLength: textFormType == "Item Name" ? 50 : null,
      decoration: InputDecoration(
        label: Text(textFormType, style: TextStyle(fontSize: 20)),
      ),
    );
  }
}
