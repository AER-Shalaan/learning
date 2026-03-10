import 'package:injectable/injectable.dart';
import 'package:learning/config/base_response/base_response.dart';
import 'package:learning/features/home/data/data_sources/home_local_data_source_contract.dart';
import 'package:learning/features/home/data/data_sources/home_remote_data_source_contract.dart';
import 'package:learning/features/home/data/models/product_dto.dart';
import 'package:learning/features/home/domain/models/product_model.dart';
import 'package:learning/features/home/domain/repo/home_repo_contract.dart';

// implementation for the home repository abstract class
// the repository is responsible for getting the data from the data sources and converting it to the domain models and return it to the use case
@Injectable(as: HomeRepoContract)
// the @injectable annotation is used to tell the injectable package that this class is a dependency that can be injected and it will be registered in the dependency injection system as an implementation for the HomeRepoContract
class HomeRepoImpl implements HomeRepoContract {
  // inject the local and remote data sources contract in the repository constructor
  HomeRepoImpl(this.homeLocalDataSource, this.homeRemoteDataSource);
  // declare the local and remote data sources contract as final variables
  final HomeLocalDataSourceContract homeLocalDataSource;
  final HomeRemoteDataSourceContract homeRemoteDataSource;

  // implement the getProducts method
  @override
  Future<BaseResponse<List<ProductModel>>> getProducts({int? page, int? limit}) async {
    // check for internet connection
    // convert the data from DTO(data transfer object) to the product model and return it
    final response = await homeRemoteDataSource.getProducts(page: page, limit: limit);
    switch (response) {
      case SuccessBaseResponse<List<ProductDTO>>():
        final products = response.data.map((productDTO) => productDTO.toDomain()).toList();
        return SuccessBaseResponse<List<ProductModel>>(data: products);
      case ErrorBaseResponse<List<ProductDTO>>():
        return ErrorBaseResponse<List<ProductModel>>(exception: response.exception);
    }
  }

  // implement the getCategories method
  @override
  Future<List<String>> getCategories() {
    // check for internet connection
    // convert the data from DTO(data transfer object) to the category model and return it
    throw UnimplementedError();
  }
}
