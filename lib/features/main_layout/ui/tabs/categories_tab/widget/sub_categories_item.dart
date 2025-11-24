import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:flutter/material.dart';

class SubCategoriesItem extends StatelessWidget {
  final String image;
  final String title;
  final void Function() navigation;
  const SubCategoriesItem(this.image, this.title, this.navigation, {super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => navigation(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                border: BoxBorder.all(color: AppColors.cartItem, width: 1),
              ),
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(5),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ),
          ),
          Text(
            title,
            style: AppStyle.getRegularStyle.copyWith(fontSize: 14),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
