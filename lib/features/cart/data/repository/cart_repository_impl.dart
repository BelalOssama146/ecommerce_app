import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/resources/app_constants.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/features/cart/data/models/response/cart_dm.dart';
import 'package:ecommerce_app/features/cart/data/repository/data_source/cart_remote_data_source.dart';
import 'package:ecommerce_app/features/cart/domain/mappers/cart_mappers.dart';
import 'package:ecommerce_app/features/cart/domain/model/cart_entity.dart';
import 'package:ecommerce_app/features/cart/domain/repository/cart_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';

@Injectable(as:CartRepository )
class CartRepositoryImpl extends CartRepository {
    CartRemoteDataSource cartRemoteDataSource;
    InternetConnectionChecker internetConnectionChecker;
    CartMapper cartMapper;
    CartRepositoryImpl(this.cartRemoteDataSource,this.internetConnectionChecker,this.cartMapper);
    @override
    Future<Either<Failure, CartEntity>> getCart() async{
        try{
            final isConnected = await internetConnectionChecker.hasConnection;
            if(!isConnected){
                return Left(Failure(AppConstants.internetErrorMessage));
            }
            Either<Failure, CartDM> either = await cartRemoteDataSource.getCart();
           return either.fold(
                ifLeft: (failure){
                    return Left(failure);
                },
                ifRight: (cartDm){
                    return Right(cartMapper.toCart(cartDm));
                });
        }catch(e){
            return Left(Failure(e.toString()));
        }

    }

  @override
  Future<Either<Failure, CartEntity>> addToCart(String productId)async {
    try{
        final isConnected = await internetConnectionChecker.hasConnection;
        if(!isConnected){
           return Left(Failure(AppConstants.internetErrorMessage));
        }
        Either<Failure,CartDM> either = await cartRemoteDataSource.addToCart(productId);
        return either.fold(
            ifLeft: (failure){
                return Left(failure);
            },
            ifRight: (cartDm){
                return Right(cartMapper.toCart(cartDm));
            }
        );

    }catch(e){
        return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CartEntity>> removeFromCart(String productId) async{
    try{
      final isConnected = await internetConnectionChecker.hasConnection;
      if(!isConnected){
        return Left(Failure(AppConstants.internetErrorMessage));
      }
      Either<Failure,CartDM> either = await cartRemoteDataSource.removeFromCart(productId);
      return either.fold(
          ifLeft: (failure){
            return Left(failure);
          },
          ifRight: (cartDm){
            return Right(cartMapper.toCart(cartDm));
          }
      );
    }catch(e){
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CartEntity>> updateCartItemQuantity(String productId, int count) async{
        try{
            final isConnected = await internetConnectionChecker.hasConnection;
            if(!isConnected){
                return Left(Failure(AppConstants.internetErrorMessage));
            }
            Either<Failure,CartDM> either = await cartRemoteDataSource.updateCartItemQuantity(productId, count);
            return either.fold(ifLeft: (failure){
                return Left(failure);
            }, ifRight: (cartDm){
                return Right(cartMapper.toCart(cartDm));
            });
        }catch(e){
            return Left(Failure(e.toString()));
        }
  }
}
