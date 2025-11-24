import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/core/widgets/home_screen_appbar.dart';
import 'package:ecommerce_app/di/di.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:ecommerce_app/features/products_screen/products_cubit/product_cubit.dart';
import 'package:ecommerce_app/features/products_screen/products_cubit/product_cubit_state.dart';
import 'package:ecommerce_app/features/products_screen/widget/product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsScreen extends StatefulWidget{
  final String categoryId;
  const ProductsScreen({super.key,required this.categoryId});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeScreenAppbar(),
      body: BlocBuilder<ProductCubit,ProductCubitState>(
        bloc: getIt<ProductCubit>()..loadProducts(widget.categoryId),
        builder: (context,state){
          if(state.productApiState is BaseSuccessState){
            List<ProductEntity> products = (state.productApiState as BaseSuccessState).data;
            return buildProductList(products);
          }else if(state.productApiState is BaseErrorState){
            String errorMessage = (state.productApiState as BaseErrorState).errorMessage;
            return ErrorWidget(errorMessage);
          }else{
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  Widget buildProductList(List<ProductEntity> products) {
    return Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                itemCount: products.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 8,
                    mainAxisSpacing:8,
                    childAspectRatio: 7/11,

                  ),
                  itemBuilder:(context,index) =>
                      InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, Routes.productsDetails,arguments: products[index]);
                          },
                          child: ProductCard(productEntity: products[index]))),
            ),
          ],
        ),
      );
  }
}
