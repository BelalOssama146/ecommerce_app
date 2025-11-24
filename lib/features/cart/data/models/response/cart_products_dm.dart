import 'package:ecommerce_app/features/main_layout/data/models/product_dm.dart';

class CartProductsDM {
  CartProductsDM({
    this.count,
    this.id,
    this.product,
    this.totalPriceInCart,});

  CartProductsDM.fromJson(dynamic json) {
    count = json['count'];
    id = json['_id'];
    product = json['product'] != null ? ProductDM.fromJson(json['product']) : null;
    totalPriceInCart = json['price'];
  }
  int? count;
  String? id;
  ProductDM? product;
  int? totalPriceInCart;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['count'] = count;
    map['_id'] = id;
    if (product != null) {
      map['product'] = product?.toJson();
    }
    map['price'] = totalPriceInCart;
    return map;
  }

}
