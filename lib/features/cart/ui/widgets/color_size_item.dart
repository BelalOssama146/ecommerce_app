import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:flutter/material.dart';

class ColorAndSizeCartItem extends StatelessWidget{
  final Color color;
  final int size;
  final String colorName;
  const ColorAndSizeCartItem({super.key, required this.color, required this.size, required this.colorName});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 7.5,
          backgroundColor: color,
        ),
        SizedBox(width: 8,),
        Text(colorName,style: AppStyle.formFieldStyle.copyWith(fontSize: 14)),
        SizedBox(width: 2,),
        Container(width: 2,height: 15,color: AppColors.lightGrey,),
        SizedBox(width: 2,),
        Text("Size: $size",style: AppStyle.formFieldStyle.copyWith(fontSize: 14),),
      ],
    );
  }
}
