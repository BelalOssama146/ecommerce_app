import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/widgets/heart_button.dart';
import 'package:flutter/material.dart';

class ProductItem extends StatelessWidget{
  final String imageUrl;
  final void Function()? onTap;
  const ProductItem({super.key, required this.imageUrl, this.onTap});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      imageBuilder: (context, imageProvider) =>
          Container(
            width: double.infinity,
            height: 300,
            decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            border: BoxBorder.all(width: 1,color: AppColors.cartItem),
            image: DecorationImage(
              image: imageProvider, fit: BoxFit.fitWidth,
              ),
        ),
          alignment: Alignment.topRight,
          child: HeartButton(
            onTap: onTap ,),
      ),
      placeholder: (context, url) => CircularProgressIndicator(),
      errorWidget: (context, url, error) => Icon(Icons.error),
    );
  }
}
