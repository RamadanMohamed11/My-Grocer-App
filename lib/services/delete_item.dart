import 'package:shop_app/helper/api.dart';

class DeleteItem {
  Future<dynamic> deleteItem(String id) async {
    final dynamic data = await API().delete(
      url:
          'https://shop-app-4bec7-default-rtdb.firebaseio.com/shopping_list/$id.json',
    );

    return data;
  }
}
