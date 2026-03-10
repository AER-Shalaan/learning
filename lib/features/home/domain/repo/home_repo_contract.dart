import 'package:learning/config/base_response/base_response.dart';
import 'package:learning/features/home/domain/models/product_model.dart';

//interface for the home repository
abstract class HomeRepoContract {
  // abstract method to get products
  Future<BaseResponse<List<ProductModel>>> getProducts({int? page, int? limit});
  Future<List<String>> getCategories();
}
