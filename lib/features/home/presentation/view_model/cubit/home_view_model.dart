import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:learning/config/base_response/base_response.dart';
import 'package:learning/features/home/domain/models/product_model.dart';
import 'package:learning/features/home/domain/use_cases/get_categories_use_case.dart';
import 'package:learning/features/home/domain/use_cases/get_products_use_case.dart';
import 'package:learning/features/home/presentation/view_model/states/home_event.dart';
import 'package:learning/features/home/presentation/view_model/states/home_state.dart';

@injectable
class HomeViewModel extends Cubit<HomeState> {
  // inject the use case in the view model constructor
  HomeViewModel(this._getProductsUseCase, this._getCategoriesUseCase)
    : super(HomeState());

  // declare the use case as a final variable
  final GetProductsUseCase _getProductsUseCase;
  final GetCategoriesUseCase _getCategoriesUseCase;

  void doEvent(HomeEvent event) {
    switch(event) {
      case GetAllDataEvent():
        _getAllData();
        break;
      case GetProducts1Event():
        _getProducts1();
        break;
      case GetProducts2Event():
        _getProducts2();
        break;
      case GetCategoriesEvent():
        _getCategories();
        break;
    }
  }

  Future<void> _getAllData() async {
    Future.wait([_getProducts1(), _getProducts2()]);
  }

  // create a method to call the use case
  Future<void> _getProducts1() async {
    emit(
      state.copyWith(
        productsListState1: state.productsListState1.copyWith(
          isLoadingParam: true,
        ),
      ),
    );

    final response = await _getProductsUseCase.call(page: 2, limit: 23);

    switch (response) {
      case SuccessBaseResponse<List<ProductModel>>():
        emit(
          state.copyWith(
            productsListState1: state.productsListState1.copyWith(
              isLoadingParam: false,
              dataParam: response.data,
            ),
          ),
        );
        // State is now HomeSuccessState
        break;
      case ErrorBaseResponse<List<ProductModel>>():
        emit(
          state.copyWith(
            productsListState1: state.productsListState1.copyWith(
              isLoadingParam: false,
              errorMessageParam: response.errorMessage,
            ),
          ),
        );
        // State is now HomeErrorState
        break;
    }
  }

  Future<void> _getProducts2() async {
    // State is now HomeInatialState
    emit(state.copyWith(isLoadingProduct2: true));
    // State is now HomeLoadingState

    final response = await _getProductsUseCase.call(page: 1, limit: 10);

    switch (response) {
      case SuccessBaseResponse<List<ProductModel>>():
        emit(
          state.copyWith(
            isLoadingProduct2: false,
            productsList2: response.data,
          ),
        );
        // State is now HomeSuccessState
        break;
      case ErrorBaseResponse<List<ProductModel>>():
        emit(
          state.copyWith(
            isLoadingProduct2: false,
            errorMessage2: response.errorMessage,
          ),
        );
        // State is now HomeErrorState
        break;
    }
  }

  Future<void> _getCategories() async {
    await _getCategoriesUseCase.call();
  }
}
