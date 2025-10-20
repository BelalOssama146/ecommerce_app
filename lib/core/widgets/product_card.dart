import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  final ProductEntity productEntity;

  const ProductCard({
    super.key, required this.productEntity});

  String truncateTitle(String title){
    List<String> words = title.split('');
    if(words.length >=4){
      return title;
    } else{
      return "${words.sublist(0, 4).join(' ')}..";
    }
  }
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return SizedBox(
        width: 200,
      height: 280,
      child: Container(
        width: 280,
        margin: EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
              width: 1,
          color: AppColors.primary)
        ),
        child: Column(
          children: [
            Expanded(
              flex: 1,
              child: Stack(
                alignment: AlignmentDirectional.center,
                children: [
                  SizedBox(
                    height: height,
                    child: ClipRRect(
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                        child: AspectRatio(
                            aspectRatio: 16/9,
                            child: CachedNetworkImage(
                              width: 100,
                              height: 100,
                              imageUrl: productEntity.image,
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
                                    image: DecorationImage(
                                        image: imageProvider,
                                        fit: BoxFit.cover
                                    ),
                                  ),
                                );
                              },
                            ),
                        )
                    ),
                  ),
                  Positioned(
                      top: height*0.01,
                      right: width*0.02,
                      child: Container(
                        height: height*0.036,
                        width:  width*0.08,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 4,
                              spreadRadius: 2,
                              offset: Offset(0, 2)
                            )
                          ]
                        ),
                        child: InkWell(
                          onTap: (){},
                            child: ImageIcon(AssetImage(IconAssets.icFavourite),color: AppColors.primary,)),
                      )
                  ),
                ],
              ),
            ),
            Expanded(flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(truncateTitle(productEntity.title), style: AppStyle.getRegularStyle,maxLines: 1,),
                    SizedBox(height: 6,),
                    Text(truncateTitle(productEntity.description),maxLines: 2,
                      style: AppStyle.getRegularStyle.copyWith(fontSize: 14),),
                    SizedBox(height: 6,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("${productEntity.price} EGP ",style: AppStyle.getRegularStyle.copyWith(fontSize: 14),),
                        Text("${productEntity.priceBeforeDiscount} EGP",
                          style: AppStyle.getRegularStyle.copyWith(fontSize: 14,decoration: TextDecoration.lineThrough),),
                      ],
                    ),
                    SizedBox(height: 6,),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Reviews: ${productEntity.rating}",style: AppStyle.getRegularStyle.copyWith(fontSize: 14),),
                        InkWell(
                              onTap: (){},
                              child: Icon(Icons.add_circle_rounded,color: AppColors.primary,size: 30,)),
                      ],
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
