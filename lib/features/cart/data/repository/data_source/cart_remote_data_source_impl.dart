import 'package:dart_either/dart_either.dart';
import 'package:dio/dio.dart';
import 'package:ecommerce_app/core/resources/app_constants.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/core/utils/dio_utils.dart';
import 'package:ecommerce_app/features/cart/data/models/response/cart_dm.dart';
import 'package:ecommerce_app/features/cart/data/models/response/cart_response.dart';
import 'package:ecommerce_app/features/cart/data/repository/data_source/cart_remote_data_source.dart';
import 'package:injectable/injectable.dart';
@Injectable(as:CartRemoteDataSource)
 class CartRemoteDataSourceImpl extends CartRemoteDataSource{
    final String cartUrl = "/api/v1/cart";
    DioUtils dioUtils;
    CartRemoteDataSourceImpl(this.dioUtils);
   @override
    Future<Either<Failure, CartDM>> getCart() async{
     try{
       Dio dio = dioUtils.getInstance();
       Response serverResponse = await dio.get(cartUrl);
       if(serverResponse.statusCode! >= 200 && serverResponse.statusCode! < 300){
         CartResponse cartResponse = CartResponse.fromJson(serverResponse.data);
         return Right(cartResponse.data!);
       }else{
         return Left(Failure(AppConstants.internetErrorMessage));
       }
     }catch(e){
       return Left(Failure(e.toString()));
     }
   }
  @override
  Future<Either<Failure, CartDM>> addToCart(String productId)async {
     try{
       Dio dio = dioUtils.getInstance();
       Response serverResponse = await dio.post(cartUrl , data: {"productId" : productId});
       if(serverResponse.statusCode! >=200 && serverResponse.statusCode! < 300){
         return getCart();
       }else{
          return Left(Failure(AppConstants.internetErrorMessage));
       }
     }catch(e){
       return Left(Failure(e.toString()));
     }
  }

  @override
  Future<Either<Failure, CartDM>> removeFromCart(String productId) async{
    try{
     Dio dio = dioUtils.getInstance();
    Response serverResponse = await dio.delete("$cartUrl/$productId",);
    if(serverResponse.statusCode! >=200 && serverResponse.statusCode! < 300){
      CartResponse cartResponse = CartResponse.fromJson(serverResponse.data);
      print(serverResponse.data);
      return Right(cartResponse.data!);
    }else{
      return Left(Failure(AppConstants.internetErrorMessage));
    }
    }catch(e){
      return Left(Failure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, CartDM>> updateCartItemQuantity(String productId, int count) async{
     try{
       Dio dio = dioUtils.getInstance();
       Response serverResponse = await dio.put("$cartUrl/$productId",data: {"count" : count});
       if(serverResponse.statusCode! >=200 && serverResponse.statusCode! < 300){
         CartResponse cartResponse = CartResponse.fromJson(serverResponse.data);
         return Right(cartResponse.data!);
       }else{
         return Left(Failure(AppConstants.internetErrorMessage));
       }
     }catch(e){
       return Left(Failure(e.toString()));

     }

  }

}
