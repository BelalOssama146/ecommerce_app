import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
class CartEntity {
  List<ProductEntity> products;
  double totalPriceInCart;
  CartEntity({required this.products, required this.totalPriceInCart});
}
