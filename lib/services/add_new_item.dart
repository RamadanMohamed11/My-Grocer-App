import 'package:shop_app/helper/api.dart';

class AddNewItem {
  Future<Map<String, dynamic>> addNewItem(
    String name,
    String quantity,
    String category,
  ) async {
    final dynamic data = await API().post(
      url:
          "https://shop-app-4bec7-default-rtdb.firebaseio.com/shopping_list.json",
      body: {"name": name, "quantity": quantity, "category": category},
    );
    return data;
  }
}
