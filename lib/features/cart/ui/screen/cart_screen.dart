import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/cart/domain/model/cart_entity.dart';
import 'package:ecommerce_app/features/cart/ui/screen/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/features/cart/ui/widgets/cart_item_widget.dart';
import 'package:ecommerce_app/features/cart/ui/widgets/total_price_checkout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title: Text("Cart",style: AppStyle.appBarTitle,),
        centerTitle: true,
        elevation: 0,
        actions: [
          IconButton(onPressed: (){},
            icon:ImageIcon(AssetImage(IconAssets.icSearch), color: AppColors.primary,),),
          IconButton(onPressed: (){
            Navigator.pushNamed(context, Routes.cart);
          },
            icon:ImageIcon(AssetImage(IconAssets.icCart), color: AppColors.primary,),)
        ],
        leading: IconButton(onPressed: (){
          Navigator.pushReplacementNamed(context, Routes.mainLayout);
        },
            icon: Icon(Icons.arrow_back,color: AppColors.primary,size: 30,)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: BlocBuilder<CartCubit,BaseApiState>(
          builder: (context,state){
            CartCubit cartCubit = BlocProvider.of(context);
            if(state is BaseErrorState){
              return ErrorWidget((state).errorMessage);
            }
              CartEntity cartEntity = cartCubit.latestCart!;
              return Column(
                children: [
                  Expanded(
                    child: ListView.separated(
                        itemBuilder: (context, index){
                          return CartItemWidget(
                            imagePath: cartEntity.products[index].imageCover??"",
                            title: cartEntity.products[index].title,
                            color: Colors.orange,
                            colorName: "Orange",
                            size: 40,
                            price: cartEntity.products[index].totalPriceInCart,
                            quantity: cartEntity.products[index].numberOfItemInCart,
                            onDeleteTap: (){
                              cartCubit.removeFromCart(cartEntity.products[index].id);
                            },
                            onIncrementTap: (count){
                              cartCubit.updateProductInCart(cartEntity.products[index].id, count+1);
                            },
                            onDecrementTap: (count){
                              cartCubit.updateProductInCart(cartEntity.products[index].id, count-1);

                            },
                          );
                        },
                        separatorBuilder: (context,index){
                          return SizedBox(height: 12,);
                        },
                        itemCount: cartEntity.products.length),
                  ),
                  TotalPriceAndCheckout(
                    totalPrice: cartEntity.totalPriceInCart.toInt(),
                    checkoutButtonOnTap: (){},
                  ),
                  SizedBox(height: 40,)
                ],
              ) ;
          },
        ),
      ),
    );
  }
}
