import 'package:ecommerce_app/features/main_layout/data/models/product_dm.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:injectable/injectable.dart';
@injectable
class ProductMapper{
  ProductEntity toProduct(ProductDM productDm){
    return ProductEntity(
        id:productDm.id! ,
        imageCover: productDm.imageCover??"",
        title: productDm.title??"",
        description: productDm.description??"",
        price: productDm.price?.toDouble()??0.0,
        priceBeforeDiscount: "0", //todo : get this from backend side,
        ratingsAverage: productDm.ratingsAverage,
        ratingsQuantity: productDm.ratingsQuantity,
        images: productDm.images,
    );
  }
  List<ProductEntity> toProducts (List<ProductDM> productsDm){
    return productsDm.map((productDM)=> toProduct(productDM)).toList();
  }
}