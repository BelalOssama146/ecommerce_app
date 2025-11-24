import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/core/widgets/product_counter.dart';
import 'package:ecommerce_app/features/cart/ui/widgets/color_size_item.dart';
import 'package:flutter/material.dart';

class CartItemWidget extends StatelessWidget {
  final String imagePath;
  final String title;
  final Color color;
  final String colorName;
  final double price;
  final int quantity;
  final int size;
  final Function() onDeleteTap;
  final Function(int value) onIncrementTap;
  final Function(int value) onDecrementTap;
  const CartItemWidget({
    super.key,
    required this.imagePath,
    required this.title,
    required this.color,
    required this.colorName,
    required this.price,
    required this.quantity,
    required this.size,
    required this.onDeleteTap,
    required this.onIncrementTap,
    required this.onDecrementTap,
  });

  @override
  Widget build(BuildContext context) {
    bool isPortrait =
        MediaQuery.of(context).orientation == Orientation.portrait;
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Container(
      height: isPortrait ? height * 0.14 : width * 0.23,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        border: BoxBorder.all(color: AppColors.cartItem, width: 1),
      ),
      child: Row(
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: BoxBorder.all(color: AppColors.cartItem, width: 1),
            ),
            child: Image.network(
              imagePath,
              fit: BoxFit.cover,
              height: isPortrait ? height * 0.142 : height * 0.5,
              width: isPortrait ? width * 0.29 : width * 0.21,
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          style: AppStyle.cartTitleStyle,
                        ),
                      ),
                      InkWell(
                        onTap: onDeleteTap,
                        child: ImageIcon(
                          AssetImage(IconAssets.icDelete),
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  ColorAndSizeCartItem(
                    color: color,
                    size: size,
                    colorName: colorName,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Text(
                        "$price EGP",
                        maxLines: 1,
                        style: AppStyle.cartTitleStyle,
                      ),
                      const Spacer(),
                      ProductCounter(
                        add: onIncrementTap,
                        remove: onDecrementTap,
                        productCounter: quantity,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
