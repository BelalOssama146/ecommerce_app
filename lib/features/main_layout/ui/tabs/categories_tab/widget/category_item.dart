import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
import 'package:flutter/material.dart';

class CategoryItem extends StatelessWidget {
  final CategoryEntity category;
  final int index;
  final bool isSelected;
  final Function onClickIndex;
  const CategoryItem(this.index,this.category,this.isSelected,this.onClickIndex,{super.key,});

  @override
  Widget build(BuildContext context) {
          return InkWell(
            onTap: () => onClickIndex(category,index),
            child: Container(
              padding: EdgeInsetsGeometry.all(8),
              color: isSelected? AppColors.white : AppColors.greyContainer,
              child: Row(
                children: [
                  Visibility(
                    visible: isSelected,
                    child: Container(
                      width: 8,
                      height: 72,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                  ),
                  SizedBox(width: 5,),
                  Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical:16,horizontal: 8),
                        child: Text(category.name??"",style: AppStyle.getRegularStyle,),
                      )),
                ],
              ),
            ),
          );
        }
      }
