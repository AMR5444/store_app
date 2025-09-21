import 'package:store/helper/api.dart';

class AllCategoriesService {
  Future<List<dynamic>> getAllCategoriesProduct() async {
    List<dynamic> data =
        await Api().get(url: 'https://fakestoreapi.com/products/categories');

    return data;
  }
}
