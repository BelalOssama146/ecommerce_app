import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

class ProductCounter extends StatelessWidget{
  final Function(int) add;
  final Function(int) remove;
  final int productCounter;
  const ProductCounter({super.key, required this.add, required this.remove, required this.productCounter});

  @override
  Widget build(BuildContext context) {
    return Container(
     // width: MediaQuery.of(context).size.width*0.20,
    //  height: MediaQuery.of(context).size.height*0.14,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8,horizontal: 16),
        child: Row(
          children: [
            InkWell(
              onTap: (){
                remove.call(productCounter);
              },
                child: Icon(Icons.remove_circle_outline,color: AppColors.white,size: 20,)),
            SizedBox(width: 20,),
            Text("$productCounter",style: AppStyle.titlesTextStyle,),
            SizedBox(width: 20,),
            InkWell(
              onTap: (){
                add.call(productCounter);
              },
                child: Icon(Icons.add_circle_outline,color: AppColors.white,size: 20,)),
          ],
        ),
      ),
    );
  }
}
