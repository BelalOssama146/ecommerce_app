import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:flutter/material.dart';

class HeartButton extends StatefulWidget{
  final void Function()? onTap;
  const HeartButton({super.key, required this.onTap});

  @override
  State<HeartButton> createState() => _HeartButtonState();
}

class _HeartButtonState extends State<HeartButton> {
  String heartIcon = IconAssets.icHeart;
  bool isClicked = false;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      customBorder: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15)
      ),
      onTap: (){
        setState(() {
          isClicked = !isClicked;
          heartIcon = !isClicked ? IconAssets.icHeart : IconAssets.icClickedHeart ;
          widget.onTap?.call();
        });
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 16,right: 16),
        child: Material(
          elevation: 5,
          color: AppColors.white,
          shape: const StadiumBorder(),
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: ImageIcon(
              AssetImage(heartIcon),
              color: AppColors.primary,
            ),
          ),
        ),
      ),
    );
  }
}
