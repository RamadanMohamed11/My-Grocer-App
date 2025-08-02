import 'package:shop_app/helper/api.dart';

class EditItem {
  Future<dynamic> editItem({
    required String name,
    required String quantity,
    required String category,
    required String id,
  }) async {
    final dynamic data = await API().put(
      url:
          'https://shop-app-4bec7-default-rtdb.firebaseio.com/shopping_list/$id.json',
      body: {"name": name, "quantity": quantity, "category": category},
    );
    return data;
  }
}
