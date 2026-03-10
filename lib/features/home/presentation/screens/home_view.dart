import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learning/config/di/di.dart';
import 'package:learning/features/home/presentation/view_model/cubit/home_view_model.dart';
import 'package:learning/features/home/presentation/view_model/states/home_event.dart';
import 'package:learning/features/home/presentation/view_model/states/home_state.dart';
import 'package:learning/features/home/presentation/widgets/product_hroizontal_list.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});
  final HomeViewModel viewModel = getIt.get<HomeViewModel>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Home",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: BlocProvider<HomeViewModel>(
        create: (context) => viewModel..doEvent(GetAllDataEvent()),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              BlocBuilder<HomeViewModel, HomeState>(
                builder: (context, state) {
                  return ProductHroizontalList(
                    title: "Home Appliances",
                    isLoading: state.productsListState1.isLoading,
                    errorMessage: state.productsListState1.errorMessage,
                    productsList: state.productsListState1.data ?? [],
                  );
                },
                buildWhen: (previous, current) {
                  return current.productsListState1 !=
                      previous.productsListState1;
                },
              ),
              const SizedBox(height: 32),
              BlocBuilder<HomeViewModel, HomeState>(
                builder: (context, state) {
                  return ProductHroizontalList(
                    title: "New Arrivals",
                    isLoading: state.isLoadingProduct2,
                    errorMessage: state.errorMessage2,
                    productsList: state.productsList2,
                  );
                },
                buildWhen: (previous, current) {
                  return previous.isLoadingProduct2 !=
                          current.isLoadingProduct2 ||
                      previous.errorMessage2 != current.errorMessage2 ||
                      previous.productsList2 != current.productsList2;
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
