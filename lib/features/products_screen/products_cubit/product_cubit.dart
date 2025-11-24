import 'package:dart_either/dart_either.dart';
import 'package:ecommerce_app/core/utils/app_error.dart';
import 'package:ecommerce_app/core/utils/base_api_state.dart';
import 'package:ecommerce_app/features/main_layout/domain/models/product_entity.dart';
import 'package:ecommerce_app/features/products_screen/domain/usecase/get_product_by_category_usecase.dart';
import 'package:ecommerce_app/features/products_screen/products_cubit/product_cubit_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
@injectable
class ProductCubit extends Cubit<ProductCubitState>{
  GetProductByCategoryUsecase getProductByCategoryUsecase;
  ProductCubit(this.getProductByCategoryUsecase)
      :super(ProductCubitState.initial());
  void loadProducts(String categoryId) async{
    emit(state.copyWith(productApiState: BaseLoadingState()));
    Either<Failure,List<ProductEntity>> either = await getProductByCategoryUsecase.execute(categoryId);
    return either.fold(ifLeft: (failure){
       emit(state.copyWith(productApiState: BaseErrorState(failure.errorMessage)));
    }, ifRight: (products){
      emit(state.copyWith(productApiState: BaseSuccessState(products)));
    });
  }

}