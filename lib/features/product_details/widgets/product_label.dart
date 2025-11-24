import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:flutter/material.dart';

class ProductLabel extends StatelessWidget{
  final String productName ;
  final String productPrice;
  const ProductLabel({super.key, required this.productName, required this.productPrice});

  @override
  Widget build(BuildContext context) {
    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(child: Text(productName, style: AppStyle.cartTitleStyle,maxLines: 1,)),
        Text(productPrice, style: AppStyle.cartTitleStyle,),
      ],
    );
  }
}
