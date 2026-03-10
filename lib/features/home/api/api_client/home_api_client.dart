import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:learning/core/values/api_param.dart';
import 'package:learning/core/values/endpoints.dart';
import 'package:learning/features/home/data/models/product_response.dart';
import 'package:retrofit/retrofit.dart';

part 'home_api_client.g.dart';

@injectable
@RestApi()
abstract class HomeApiClient {
  @factoryMethod
  factory HomeApiClient(Dio dio) = _HomeApiClient;

  @GET(AppEndPoint.getProducts)
  Future<ProductResponse> getProductsResponse({
    @Query(ApiParam.pageNumber) int? page,
    @Query(ApiParam.limit) int? limit,
  });


  @GET(AppEndPoint.categories)
  Future<List<String>> getCategories();
}
