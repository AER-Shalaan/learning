import 'package:flutter/material.dart';
import 'package:learning/features/home/domain/models/product_model.dart';
import 'package:learning/features/home/presentation/widgets/item_card.dart';

class ProductHroizontalList extends StatelessWidget {
  const ProductHroizontalList({
    super.key,
    required this.title,
    this.isLoading = true,
    this.productsList = const [],
    this.errorMessage,
  });
  final String title;
  final bool isLoading;
  final List<ProductModel> productsList;
  final String? errorMessage;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        if (errorMessage != null && errorMessage!.isNotEmpty)
          Center(child: Text(errorMessage!)),

        if (productsList.isNotEmpty)
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              shrinkWrap: true,
              itemCount: productsList.length,
              itemBuilder: (context, index) {
                return ItemCard(
                  imagePath: productsList[index].imageUrl,
                  title: productsList[index].title,
                  description: productsList[index].description,
                  price: productsList[index].price,
                );
              },
            ),
          ),

        if (productsList.isEmpty && errorMessage == null && !isLoading)
          const Center(child: Text("No products found")),

        if (isLoading) const Center(child: CircularProgressIndicator()),
      ],
    );
  }
}

//  BlocBuilder<HomeViewModel, HomeState>(
//                 builder: (context, state) {
//                   switch (state) {
//                     case HomeLoadingState():
//                       return const Center(child: CircularProgressIndicator());
//                     case HomeSuccessState():
//                       return SizedBox(
//                         height: 200,
//                         child: ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           shrinkWrap: true,
//                           itemCount: state.products.length,
//                           itemBuilder: (context, index) {
//                             return ItemCard(
//                               imagePath: state.products[index].imageUrl,
//                               title: state.products[index].title,
//                               description: state.products[index].description,
//                               price: state.products[index].price,
//                             );
//                           },
//                         ),
//                       );
//                     case HomeErrorState():
//                       return Center(child: Text(state.errorMessage));
//                     default:
//                       return const Center(child: CircularProgressIndicator());
//                   }
//                 },
//               ),
