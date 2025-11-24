import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:flutter/material.dart';
import 'package:readmore/readmore.dart';

class ProductDescription extends StatelessWidget{
  final String productDescription;
  const ProductDescription({super.key, required this.productDescription});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Description",style: AppStyle.cartTitleStyle,),
        SizedBox(height: 8,),
        ReadMoreText(
          productDescription,
          style: AppStyle.formFieldStyle,
          trimExpandedText: "Read Less",
          trimCollapsedText: "Read More",
          trimMode: TrimMode.Line,
          trimLines: 3,
          colorClickableText: AppColors.primary,
        )

      ],
    );
  }
}
