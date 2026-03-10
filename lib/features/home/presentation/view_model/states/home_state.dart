import 'package:learning/config/state/base_state.dart';
import 'package:learning/features/home/domain/models/product_model.dart';

class HomeState {
  BaseState<List<ProductModel>> productsListState1 =
      BaseState<List<ProductModel>>(isLoading: true, data: const []);

  bool isLoadingProduct2 = true;
  List<ProductModel> productsList2 = [];
  String? errorMessage2;

  HomeState({
    BaseState<List<ProductModel>>? productsListState1,

    this.isLoadingProduct2 = true,
    this.productsList2 = const [],
    this.errorMessage2,
  }) {
    this.productsListState1 =
        productsListState1 ??
        BaseState<List<ProductModel>>(isLoading: true, data: const []);
  }

  HomeState copyWith({
    BaseState<List<ProductModel>>? productsListState1,

    bool? isLoadingProduct2,
    List<ProductModel>? productsList2,
    String? errorMessage2,
  }) {
    return HomeState(
      productsListState1: productsListState1 ?? this.productsListState1,
      isLoadingProduct2: isLoadingProduct2 ?? this.isLoadingProduct2,
      productsList2: productsList2 ?? this.productsList2,
      errorMessage2: errorMessage2 ?? this.errorMessage2,
    );
  }
}
// sealed class HomeState {}

// class HomeInitialState extends HomeState {}

// class HomeLoadingState extends HomeState {}

// class HomeSuccessState extends HomeState {
//   final List<ProductModel> products;
//   HomeSuccessState({required this.products});
// }

// class HomeErrorState extends HomeState {
//   final String errorMessage;
//   HomeErrorState({required this.errorMessage});
// }
