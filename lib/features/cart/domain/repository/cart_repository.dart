import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/features/cart/domain/model/cart_entity.dart';
abstract class CartRepository {
    Future<Either<Failure, CartEntity>> getCart();

    Future<Either<Failure, CartEntity>> addToCart(String productId);

    Future<Either<Failure, CartEntity>> removeFromCart(String productId);

    Future<Either<Failure, CartEntity>> updateCartItemQuantity(String productId, int count,);
}
