import 'package:ecommerce_app/features/cart/data/models/response/cart_dm.dart';
import 'package:ecommerce_app/features/cart/data/models/response/cart_products_dm.dart';
import 'package:ecommerce_app/features/cart/domain/model/cart_entity.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:injectable/injectable.dart';

@injectable
class CartMapper{
  CartEntity toCart(CartDM cartDm){
    return CartEntity(
        products: cartDm.products!.map((cartProduct) => cartProductToProduct(cartProduct)).toList(),
        totalPriceInCart: cartDm.totalCartPrice?.toDouble()??0);
  }
  ProductEntity cartProductToProduct(CartProductsDM cartProductsDm){
    return ProductEntity(
        sold: cartProductsDm.product?.sold,
        images: cartProductsDm.product?.images,
        imageCover: cartProductsDm.product?.imageCover??"",
        id: cartProductsDm.product!.id!,
        ratingsQuantity: cartProductsDm.product?.ratingsQuantity,
        title: cartProductsDm.product?.title??"",
        description: cartProductsDm.product?.description??"",
        price: cartProductsDm.product?.price?.toDouble()??0.0,
        priceBeforeDiscount: cartProductsDm.product?.price.toString()??"0.0",
        ratingsAverage: cartProductsDm.product?.ratingsAverage?.toDouble()??0.0,
        totalPriceInCart: cartProductsDm.totalPriceInCart?.toDouble()??0,
        numberOfItemInCart:cartProductsDm.count??0,
    );

  }
}