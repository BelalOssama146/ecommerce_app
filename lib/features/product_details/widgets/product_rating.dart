import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/core/widgets/product_counter.dart';
import 'package:ecommerce_app/features/cart/ui/screen/cart_cubit/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductRating extends StatelessWidget{
  final String productBuyers;
  final String productRating;
  final String productId;
  const ProductRating({super.key, required this.productBuyers, required this.productRating,required this.productId});
  @override
  Widget build(BuildContext context) {
        return Row(
          children: [
            Container(
              clipBehavior: Clip.antiAlias,
              height: 34,
              width: 102,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: BoxBorder.all(width: 1,color: AppColors.cartItem)
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8.0 , horizontal: 16),
                child: Text("$productBuyers Sold",
                  overflow: TextOverflow.ellipsis,
                  style: AppStyle.cartTitleStyle.copyWith(fontSize: 14),),
              ),
            ),
            SizedBox(width: 16,),
            ImageIcon(AssetImage(IconAssets.icRate),color: Colors.yellow,),
            Expanded(
                child:
                Text(productRating,
                  overflow: TextOverflow.ellipsis,
                  style: AppStyle.cartTitleStyle.copyWith(fontSize: 14),
                )),
            BlocBuilder<CartCubit,BaseApiState>(
              builder: (context,state){
                CartCubit cartCubit = context.read<CartCubit>();
                int count = cartCubit.getProductCount(productId);
                return ProductCounter(add: (_){
                  cartCubit.updateProductInCart(productId, count+1);
                }, remove: (_){
                  if(count>1){
                    cartCubit.updateProductInCart(productId, count-1);
                  }else{
                    cartCubit.removeFromCart(productId);
                  }
                }, productCounter: count);
              },
            )
          ]);
      }
  }
