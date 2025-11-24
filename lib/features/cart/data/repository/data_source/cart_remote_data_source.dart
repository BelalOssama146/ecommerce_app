import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/features/cart/data/models/response/cart_dm.dart';
abstract class CartRemoteDataSource {
  Future<Either<Failure, CartDM>> getCart();
  Future<Either<Failure, CartDM>> addToCart(String productId);
  Future<Either<Failure, CartDM>> removeFromCart(String productId);
  Future<Either<Failure, CartDM>> updateCartItemQuantity(String productId, int count);
}
