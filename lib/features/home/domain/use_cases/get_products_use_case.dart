import 'package:injectable/injectable.dart';
import 'package:learning/config/base_response/base_response.dart';
import 'package:learning/features/home/domain/models/product_model.dart';
import 'package:learning/features/home/domain/repo/home_repo_contract.dart';

@injectable
class GetProductsUseCase {
  // inject the repository in the use case constructor
  GetProductsUseCase(this.homeRepo);
  // declare the repository as a final variable
  final HomeRepoContract homeRepo;
  Future<BaseResponse<List<ProductModel>>> call({int? page, int? limit}) async {
    return await homeRepo.getProducts(page: page, limit: limit);
  }
}
