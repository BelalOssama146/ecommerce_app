import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/category_entity.dart';
import 'package:flutter/material.dart';

class CustomCategoryWidget extends StatelessWidget {
  final CategoryEntity categoryEntity;
  const CustomCategoryWidget({super.key, required this.categoryEntity});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CachedNetworkImage(
            width: MediaQuery.of(context).size.height*0.125,
            height: MediaQuery.of(context).size.height*0.125,
            imageUrl: categoryEntity.imageUrl??"",
            fit:BoxFit.cover,
            placeholder: (context,url){
              return Center(child: const CircularProgressIndicator());
            },
            errorWidget: (context , url , error){
              return Center(child: const Icon(Icons.error));
            },
            imageBuilder: (context,imageProvider){
              return Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover
                  ),
                ),
              );
            },
        ),
        SizedBox(height: 8,),
        Text(categoryEntity.name?? "",style: AppStyle.getRegularStyle,)
      ],
    );
  }
}
