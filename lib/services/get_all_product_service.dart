import 'package:store/helper/api.dart';
import 'package:store/models/product_model.dart';

class AllProductService {
  Future<List<ProductModel>> getAllProduct() async {
    var data = await Api().get(
      url: 'https://fakestoreapi.com/products',
    );

    if (data is List) {
      return data.map((item) => ProductModel.fromJson(item)).toList();
    } else {
      throw Exception("API did not return a list");
    }
  }
}
