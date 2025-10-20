import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:flutter/material.dart';

class CustomSectionBar extends StatelessWidget {
  final String sectionName;
  final Function function;
  const CustomSectionBar({
    super.key, 
    required this.sectionName, 
    required this.function});

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal:16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(sectionName,style: AppStyle.titlesTextStyle.copyWith(color: AppColors.primary),),
          TextButton(onPressed: (){
            function();
          }, child: Text(
            "view all",
            style: AppStyle.getRegularStyle.copyWith(fontSize: 14),))
        ],
      ),
    );
  }
}
