import 'package:injectable/injectable.dart';
import 'package:learning/features/home/data/data_sources/home_local_data_source_contract.dart';
import 'package:learning/features/home/data/models/product_dto.dart';

@Injectable(as: HomeLocalDataSourceContract)
class HomeLocalDataSourceImpl implements HomeLocalDataSourceContract {
  @override
  Future<List<String>> getCategories() {
    return Future.value(<String>[]);
  }

  @override
  Future<List<ProductDTO>> getProducts() {
    return Future.value(<ProductDTO>[]);
  }
}
