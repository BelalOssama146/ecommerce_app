import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_app/core/resources/app_assets.dart';
import 'package:ecommerce_app/core/resources/app_colors.dart';
import 'package:ecommerce_app/core/resources/app_style.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/cart/ui/screen/cart_cubit/cart_cubit.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductCard extends StatefulWidget {
  final ProductEntity productEntity;
  const ProductCard({super.key, required this.productEntity});

  @override
  State<ProductCard> createState() => _ProductCardState();

}
class _ProductCardState extends State<ProductCard> {

  late CartCubit cartCubit;
  bool isClicked = false;
  String heartIcon = IconAssets.icHeart;
  String truncateTitle(String title) {
    List<String> words = title.split('');
    if (words.length >= 4) {
      return title;
    } else {
      return "${words.sublist(0, 4).join(' ')}..";
    }
  }
@override
  void initState() {
    super.initState();
    cartCubit = BlocProvider.of<CartCubit>(context);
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
          border: Border.all(width: 1, color: AppColors.primary),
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
                        aspectRatio: 16 / 9,
                        child: CachedNetworkImage(
                          width: 100,
                          height: 100,
                          imageUrl: widget.productEntity.imageCover??"",
                          fit: BoxFit.cover,
                          placeholder: (context, url) {
                            return Center(
                              child: const CircularProgressIndicator(),
                            );
                          },
                          errorWidget: (context, url, error) {
                            return Center(child: const Icon(Icons.error));
                          },
                          imageBuilder: (context, imageProvider) {
                            return Container(
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: imageProvider,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    top: height * 0.01,
                    right: width * 0.02,
                    child: Container(
                      height: height * 0.036,
                      width: width * 0.08,
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            spreadRadius: 2,
                            offset: Offset(0, 2),
                          ),
                        ],
                      ),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            isClicked = !isClicked;
                            heartIcon = !isClicked? IconAssets.icHeart : IconAssets.icClickedHeart;
                          });
                        },
                        child: ImageIcon(
                          AssetImage(heartIcon),
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      truncateTitle(widget.productEntity.title),
                      style: AppStyle.getRegularStyle,
                      maxLines: 1,
                    ),
                    SizedBox(height: 6),
                    Text(
                      truncateTitle(widget.productEntity.description),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppStyle.getRegularStyle.copyWith(fontSize: 14),
                    ),
                    SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "${widget.productEntity.price} EGP ",
                          style: AppStyle.getRegularStyle.copyWith(
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          "${widget.productEntity.priceBeforeDiscount} EGP",
                          style: AppStyle.getRegularStyle.copyWith(
                            fontSize: 14,
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Reviews: ${widget.productEntity.ratingsAverage}",
                          style: AppStyle.getRegularStyle.copyWith(
                            fontSize: 14,
                          ),
                        ),
                        buildIconsInCart()
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget buildIconsInCart(){
    return BlocBuilder<CartCubit,BaseApiState>(
      builder: (context,state){
        CartCubit cartCubit = BlocProvider.of(context,listen: false);
          bool isInCart = cartCubit.productIsInCart(widget.productEntity.id);
          return InkWell(
            onTap: () {
              if(isInCart){
                cartCubit.removeFromCart(widget.productEntity.id);
              }else{
                cartCubit.addToCart(widget.productEntity.id);
              }
            },
            child: Icon(
              isInCart? Icons.remove_circle_rounded : Icons.add_circle_rounded,
              color: AppColors.primary,
              size: 30,
            ),
          );
      },
    );
  }
}
