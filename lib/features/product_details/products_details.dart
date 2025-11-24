import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/core/routes_manager/routes.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/core/widgets/custom_elevated_button.dart';
import 'package:ecommerce_app/features/cart/ui/screen/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:ecommerce_app/features/product_details/widgets/prdouct_color.dart';
import 'package:ecommerce_app/features/product_details/widgets/prdouct_slider.dart';
import 'package:ecommerce_app/features/product_details/widgets/product_description.dart';
import 'package:ecommerce_app/features/product_details/widgets/product_item.dart';
import 'package:ecommerce_app/features/product_details/widgets/product_label.dart';
import 'package:ecommerce_app/features/product_details/widgets/product_rating.dart';
import 'package:ecommerce_app/features/product_details/widgets/product_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductsDetails extends StatelessWidget{
  final ProductEntity product;
  const ProductsDetails(this.product,{super.key});

  @override
  Widget build(BuildContext context) {
    CartCubit cartCubit = BlocProvider.of<CartCubit>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Product Details",style: AppStyle.appBarTitle,),
        centerTitle: true,
        elevation: 0,
        leading: IconButton(onPressed: (){
          Navigator.pushReplacementNamed(context, Routes.productsScreen,);
        },
            icon: Icon(Icons.arrow_back,color: AppColors.primary,size: 30,)),
        actions: [
          IconButton(onPressed: (){},
              icon: ImageIcon(AssetImage(IconAssets.icSearch),color: AppColors.primary,)),
          IconButton(onPressed: (){
            Navigator.pushNamed(context, Routes.cart);
          },
              icon: ImageIcon(AssetImage(IconAssets.icCart),color: AppColors.primary,))
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.only(left: 16,right: 16,bottom: 60),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
                ProductSlider(items:
                 product.images!.map((image)=> ProductItem(imageUrl: image)).toList(), initialIndex: 0,),
                SizedBox(height: 24,),
                ProductLabel(
                    productName: product.title,
                    productPrice: product.price.toString()),
              SizedBox(height: 16,),
              ProductRating(
                  productId: product.id,
                  productBuyers: "Unknown",
                  productRating: "${product.ratingsAverage} (${product.ratingsQuantity})"),
              SizedBox(height: 16,),
              ProductDescription(
                  productDescription:product.description),
              SizedBox(height: 16,),
              //todo: Add Size to backend
              ProductSize(size: [38,39,40,41,42],onSelected:(){} ,),
              SizedBox(height: 16,),
              ProductColor(
                  colors: [Colors.black54,Colors.red,Colors.blue,Colors.green,Colors.pink],
                  onSelected: (){}, ),
              SizedBox(height: 48,),
              Row(
                children: [
                  Column(
                    children: [
                      Text("Total Price", style: AppStyle.cartTitleStyle.copyWith(color: AppColors.lightGrey)),
                      SizedBox(height: 12,),
                      BlocBuilder<CartCubit,BaseApiState>(
                        builder: (context,state){
                          final count = cartCubit.getProductCount(product.id);
                          final totalPrice = count * product.price;
                          return Text(totalPrice.toString(),style: AppStyle.cartTitleStyle,);
                    },)
                    ],
                  ),
                  SizedBox(width: 33,),
                  Expanded(
                    child: CustomElevatedButton(
                        label: "Add to cart",
                        radius: 20,
                        textStyle: AppStyle.titleHeader,
                        prefixIcon: ImageIcon(AssetImage(IconAssets.icAdd),color: AppColors.white,size: 20,),
                        onTap: (){
                          cartCubit.addToCart(product.id);
                        }),
                  )
                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}
