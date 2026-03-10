import 'package:injectable/injectable.dart';
import 'package:learning/config/base_response/base_response.dart';
import 'package:learning/features/home/data/data_sources/home_remote_data_source_contract.dart';
import 'package:learning/features/home/data/models/product_dto.dart';
import 'package:learning/features/home/api/api_client/home_api_client.dart';

@Injectable(as: HomeRemoteDataSourceContract)
class HomeRemoteDataSourceImpl implements HomeRemoteDataSourceContract {
  // inject the home api client to be used in the data source implementation
  HomeRemoteDataSourceImpl(this.homeApiClient);
  // the home api client instance to be used in the data source implementation
  final HomeApiClient homeApiClient;
  // implement the get categories method and get products method to call the home api client method to get categories
  @override
  Future<List<String>> getCategories() {
    return homeApiClient.getCategories();
  }

  @override
  Future<BaseResponse<List<ProductDTO>>> getProducts({
    int? page,
    int? limit,
  }) async {
    try {
      final response = await homeApiClient.getProductsResponse(
        page: page,
        limit: limit,
      );
      return SuccessBaseResponse<List<ProductDTO>>(data: response.data ?? []);
    } on Exception catch (e) {
      return ErrorBaseResponse<List<ProductDTO>>(exception: e);
    }
  }
}
