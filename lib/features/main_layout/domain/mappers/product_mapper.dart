import 'package:ecommerce_app/features/main_layout/data/models/product_dm.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:injectable/injectable.dart';
@injectable
class ProductMapper{
  ProductEntity toProduct(ProductDM productDm){
    return ProductEntity(
        image: productDm.imageCover??"",
        title: productDm.title??"",
        description: productDm.description??"",
        price: productDm.price.toString(),
        priceBeforeDiscount: "0", //todo : get this from backend side,
        rating: productDm.ratingsAverage.toString()
    );
  }
  List<ProductEntity> toProducts (List<ProductDM> productsDm){
    return productsDm.map((productDM)=> toProduct(productDM)).toList();
  }
}