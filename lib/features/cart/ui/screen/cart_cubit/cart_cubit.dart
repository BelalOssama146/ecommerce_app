import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/cart/domain/model/cart_entity.dart';
import 'package:ecommerce_app/features/cart/domain/repository/cart_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class CartCubit extends Cubit<BaseApiState>{
  CartRepository cartRepository;
  CartEntity? latestCart;
  CartCubit(this.cartRepository):super(BaseIdleState());

  void loadCart()async{
    emit(BaseLoadingState());
    Either<Failure,CartEntity> either = await cartRepository.getCart();
    either.fold(
        ifLeft: (failure){
           emit(BaseErrorState(failure.errorMessage));
        }, ifRight: (cart){
           latestCart = cart;
           emit(BaseSuccessState(cart));
    });
  }
  void addToCart(String productId)async{
    emit(BaseLoadingState());
    Either<Failure,CartEntity> either = await cartRepository.addToCart(productId);
    either.fold(ifLeft: (failure){
      emit(BaseErrorState(failure.errorMessage));
    },
        ifRight: (cart){
       latestCart = cart;
       emit(BaseSuccessState(cart));
        }
    );

  }
  void removeFromCart(String productId)async{
    emit(BaseLoadingState());
    Either<Failure,CartEntity> either = await cartRepository.removeFromCart(productId);
    either.fold(ifLeft: (failure){
      emit(BaseErrorState(failure.errorMessage));
    },
        ifRight: (cart){
          latestCart = cart;
           emit(BaseSuccessState(cart));
        }
    );
  }
  void updateProductInCart(String productId , int count)async{
    emit(BaseLoadingState());
    Either<Failure,CartEntity> either = await cartRepository.updateCartItemQuantity(productId, count);
    either.fold(ifLeft: (failure){
      emit(BaseErrorState(failure.errorMessage));
    },
        ifRight: (cart){
          latestCart = cart;
          emit(BaseSuccessState(cart));
        }
    );
  }

  bool productIsInCart(String productId){
      for(var product in latestCart?.products??[]){
        if(productId == product.id){
          return true;
        }
      }
      return false;
  }
  int getProductCount(String productId) {
    for (var product in latestCart?.products ?? []) {
      if (product.id == productId) {
        return product.numberOfItemInCart ?? 0;
      }
    }
    return 0;
  }
}